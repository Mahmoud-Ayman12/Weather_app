import 'package:dio/dio.dart';

class WepServise {
  final Dio dio;

  WepServise(this.dio);

  Future<Response<dynamic>> getResponse(lat, long) {
    return dio.get(
      "https://api.open-meteo.com/v1/forecast",
      queryParameters: {
        "latitude": lat,
        "longitude": long,
        "current":
            "temperature_2m,relative_humidity_2m,apparent_temperature,wind_speed_10m,weather_code,is_day",
        "hourly": "temperature_2m,weather_code,is_day",
        "daily": "weather_code,temperature_2m_max,temperature_2m_min",
        "timezone": "auto",
      },
    );
  }
}
