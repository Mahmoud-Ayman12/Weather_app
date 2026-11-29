part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class WeatherLoad extends WeatherState {}

final class WeatherSucces extends WeatherState {
  final currentWeather;
  WeatherSucces(this.currentWeather);
}

final class WeatherFaild extends WeatherState {
  final ApiErrorModel error;
  WeatherFaild({required this.error});
}
