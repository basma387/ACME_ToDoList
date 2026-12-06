import 'package:flutter/material.dart';
import 'colors.dart';

class TextStyles {
  static TextStyle title = TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.w900,
    color: ColorManager.darkGreen,
  );

  static TextStyle subtitle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: ColorManager.lightGreen,
  );

  static TextStyle task = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: ColorManager.darkRed,
  );

}