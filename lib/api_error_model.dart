import 'package:flutter/widgets.dart';

class ApiErrorModel {
  final String errorMasseg;
  final String discription;
  final IconData errorIcon;

  ApiErrorModel({
    required this.errorMasseg,
    required this.discription,
    required this.errorIcon,
  });
}
