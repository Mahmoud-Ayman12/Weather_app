import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/api_error_model.dart';

class ErrorHandelar {
  static ApiErrorModel errorhandelar(e) {
    if (e is Exception) {
      if (e is DioException) {
        switch (e.type) {
          case DioExceptionType.connectionError:
            return ApiErrorModel(
              errorMasseg: "Connection error",
              discription: "Please check your internet connection",
              errorIcon: Icons.wifi_off_rounded,
            );

          case DioExceptionType.connectionTimeout:
            return ApiErrorModel(
              errorMasseg: "Connection timeout",
              discription:
                  "Please check your internet or switch to mobile data",
              errorIcon: Icons.timer_off,
            );

          case DioExceptionType.sendTimeout:
            return ApiErrorModel(
              errorMasseg: "Send timeout",
              discription: "The request took too long to send, try again",
              errorIcon: Icons.upload_rounded,
            );

          case DioExceptionType.receiveTimeout:
            return ApiErrorModel(
              errorMasseg: "Receive timeout",
              discription: "The server took too long to respond, try again",
              errorIcon: Icons.hourglass_empty_rounded,
            );

          case DioExceptionType.badCertificate:
            return ApiErrorModel(
              errorMasseg: "Security error",
              discription: "The server certificate is not valid",
              errorIcon: Icons.gpp_bad_rounded,
            );

          case DioExceptionType.cancel:
            return ApiErrorModel(
              errorMasseg: "Request cancelled",
              discription: "The request was cancelled",
              errorIcon: Icons.cancel_outlined,
            );

          case DioExceptionType.badResponse:
            return ApiErrorModel(
              errorMasseg: "bad response",
              discription: "Some thing went wrong on here",
              errorIcon: Icons.warning_rounded,
            );

          case DioExceptionType.unknown:
            return ApiErrorModel(
              errorMasseg: "Unexpected error",
              discription:
                  "Something went wrong, check your internet and try again",
              errorIcon: Icons.error_outline_rounded,
            );
          case DioExceptionType.transformTimeout:
            // TODO: Handle this case.
            throw UnimplementedError();
        }
      }
    }
    return ApiErrorModel(
      errorMasseg: "Error ${e ?? ''}",
      discription: "Something went wrong, please try again",
      errorIcon: Icons.error_outline_rounded,
    );
  }
}
