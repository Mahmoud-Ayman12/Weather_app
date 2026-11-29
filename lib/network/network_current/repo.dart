import 'package:weather_app/network/network_current/country_name.dart';
import 'package:weather_app/network/network_current/wep_servise.dart';
import 'package:weather_app/weather_model.dart';

class Repo {
  final WepServise res;
  final CountryName ce;
  Repo(this.res, {required this.ce});

  Future<TodyWeatherModel> getWeatherTodyResults(
    double lat,
    double long,
  ) async {
    final List<String> daysOfWeek = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final resposnse = await res.getResponse(lat, long);
    final weatherResponse = resposnse.data;
    final namedContry = await ce.countryName(lat, long);
    final currnet = weatherResponse["current"];
    final hourly = weatherResponse['hourly']['time'];
    final currentWeatherCode = weatherResponse['current']['weather_code'];
    final hourlyTemperature = weatherResponse['hourly']['temperature_2m'];
    final hourlyWeatherCode = weatherResponse['hourly']['weather_code'];
    final dailyMax = weatherResponse['daily']['temperature_2m_max'];
    final dailyMin = weatherResponse['daily']['temperature_2m_min'];
    final dailyWeatherCode = weatherResponse['daily']['weather_code'];
    final isDayHourly = weatherResponse['hourly']['is_day'];

    return TodyWeatherModel.fromJson(
      currnet,
      lat,
      long,
      namedContry,
      hourly,
      hourlyTemperature,
      dailyMax,
      daysOfWeek,
      dailyMin,
      currentWeatherCode,
      hourlyWeatherCode,
      dailyWeatherCode,
      isDayHourly,
    );
  }
}
