import 'package:dio/dio.dart';

class WepSearch {
  final Dio dio;

  WepSearch({required this.dio});

  Future<Response<dynamic>> getCountrySearch(String name) async {
    return await dio.get(
      'https://geocoding-api.open-meteo.com/v1/search',
      queryParameters: {
        "name": name,
        "count": 5,
        "language": "en",
        "format": "json",
      },
    );
  }
}

// name=Egypt&count=3&language=en&format=json
