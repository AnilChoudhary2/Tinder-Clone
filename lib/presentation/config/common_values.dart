import 'package:flutter/material.dart';
import 'app_color.dart';

class CommonValues {

  static var gradientHorizontal = const LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[
      AppColor.primaryColor,
      AppColor.redColor_DF2F66,
    ],
  );
}
