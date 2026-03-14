import 'package:flutter/material.dart';
import 'package:space/core/color/app_color.dart';

abstract class AppStyle {
  static TextStyle fount24BoldWhite = TextStyle(
    color : AppColor.white,
    fontSize : 24,
    fontWeight: FontWeight.bold,
  );
  static TextStyle fount20SemiBoldWhite = TextStyle(
    color : AppColor.white,
    fontSize : 20,
    fontWeight: FontWeight.w600,
  );
  static TextStyle fount16NormalWhite = TextStyle(
    color : AppColor.white,
    fontSize : 16,
    fontWeight: FontWeight.normal,
  );
}