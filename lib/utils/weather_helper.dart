class WeatherHelper {
  WeatherHelper._();

  static String text(dynamic code) {
    if (code == 0) return "Clear";
    if (code <= 3) return "Partly\nCloudy";
    if (code == 45 || code == 48) return "Fog";
    if (code >= 51 && code <= 57) return "Drizzle";
    if (code >= 61 && code <= 67) return "Rain";
    if (code >= 71 && code <= 77) return "Snow";
    if (code >= 80 && code <= 82) return "Rain\nShowers";
    if (code >= 95 && code <= 99) return "Thunderstorm";
    return "UnKnown";
  }

  static String image(dynamic code, dynamic isDay) {
    if (code == 0 && isDay == 1) return "images/suny.png";
    if (code == 0 && isDay == 0) return "images/sleeping.png";
    if (code <= 3 && isDay == 1) return "images/weathericon.png";
    if (code <= 3 && isDay == 0) return "images/cloudy_night.png";
    if (code >= 51 && code <= 82 && isDay == 1) return "images/rain.png";
    if (code >= 51 && code <= 82 && isDay == 0) return "images/rain_night.png";
    if (code >= 95 && code <= 99) return "images/storm.png";
    return 'images/suny.png';
  }
}
