import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/local_notification_service.dart';
import 'package:weather_app/network/network_current/country_name.dart';
import 'package:weather_app/network/location_service.dart';
import 'package:weather_app/network/network_current/repo.dart';
import 'package:weather_app/network/network_current/wep_servise.dart';
import 'package:weather_app/screens/boarder_screen.dart';
import 'package:weather_app/screens/home_screen.dart';
import 'package:weather_app/work_manager_servise.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    LocalNotificationService.init(),
    WorkManagerServise().init(),
  ]);
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool('boarding_done') ?? false;
  runApp(MyApp(onBoardDone: onboardingDone));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.onBoardDone});
  final bool onBoardDone;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = WeatherCubit(
          Repo(WepServise(Dio()), ce: CountryName()),
          locationService: LocationService(),
          countryName: CountryName(),
        );
        if (onBoardDone) cubit.getWeather();
        return cubit;
      },
      child: MaterialApp(
        theme: ThemeData(fontFamily: "Naruto"),
        home: onBoardDone ? const HomeScreen() : const BoarderScreen(),
      ),
    );
  }
}
