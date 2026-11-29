import 'package:geocoding/geocoding.dart';

class TodyWeatherModel {
  final double lat;
  final double long;
  final Placemark countryName;
  final double temperature;
  final int humidity;
  final double feelLike;
  final double windSpeed;
  final List<dynamic> hourly;
  final List<dynamic> hourlyTemperature;
  final List<dynamic> dailyMax;
  final List<dynamic> dailyMin;
  final List<String> daysOfWeek;
  final int currentWeatherCode;
  final List<dynamic> hourlyWeatherCode;
  final List<dynamic> dailyWeatherCode;
  final isDayCurrent;
  final isDayHourly;

  TodyWeatherModel({
    required this.temperature,
    required this.humidity,
    required this.feelLike,
    required this.windSpeed,
    required this.lat,
    required this.long,
    required this.countryName,
    required this.hourly,
    required this.hourlyTemperature,
    required this.dailyMax,
    required this.daysOfWeek,
    required this.dailyMin,
    required this.currentWeatherCode,
    required this.hourlyWeatherCode,
    required this.dailyWeatherCode,
    required this.isDayCurrent,
    required this.isDayHourly,
  });

  factory TodyWeatherModel.fromJson(
    Map<String, dynamic> json,
    lat,
    long,
    Placemark namedContry,
    hourly,
    hourlyTemperature,
    dailyMax,
    List<String> daysOfWeek,
    dailyMin,
    currentWeatherCode,
    hourlyWeatherCode,
    dailyWeatherCode,
    isDayHourly,
  ) {
    return TodyWeatherModel(
      temperature: json["temperature_2m"],
      humidity: json["relative_humidity_2m"],
      feelLike: json["apparent_temperature"],
      windSpeed: json["wind_speed_10m"],
      isDayCurrent: json["is_day"],

      lat: lat,
      long: long,
      countryName: namedContry,
      hourly: hourly,
      hourlyTemperature: hourlyTemperature,
      dailyMax: dailyMax,
      daysOfWeek: daysOfWeek,
      dailyMin: dailyMin,
      currentWeatherCode: currentWeatherCode,
      hourlyWeatherCode: hourlyWeatherCode,
      dailyWeatherCode: dailyWeatherCode,
      isDayHourly: isDayHourly,
    );
  }
}
