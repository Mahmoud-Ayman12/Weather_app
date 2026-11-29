import 'package:bloc/bloc.dart';

import 'package:flutter/material.dart';

import 'package:weather_app/api_error_model.dart';
import 'package:weather_app/error_handelar.dart';
import 'package:weather_app/network/network_current/country_name.dart';
import 'package:weather_app/network/location_service.dart';
import 'package:weather_app/network/network_current/repo.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(
    this.repo, {
    required this.locationService,
    required this.countryName,
  }) : super(WeatherInitial());
  final Repo repo;
  final LocationService locationService;
  final CountryName countryName;

  Future<void> getWeather() async {
    try {
      emit(WeatherLoad());
      final position = await locationService.getCurrentLocation();
      final current = await repo.getWeatherTodyResults(
        position.latitude,
        position.longitude,
      );
      emit(WeatherSucces(current));
    } catch (e) {
      emit(WeatherFaild(error: ErrorHandelar.errorhandelar(e)));
    }
  }

  Future<void> refreshWeather() async {
    try {
      final possition = await locationService.getCurrentLocation();
      final searchWeather = await repo.getWeatherTodyResults(
        possition.latitude,
        possition.longitude,
      );
      emit(WeatherSucces(searchWeather));
    } catch (e) {
      emit(WeatherFaild(error: ErrorHandelar.errorhandelar(e)));
    }
  }
}
