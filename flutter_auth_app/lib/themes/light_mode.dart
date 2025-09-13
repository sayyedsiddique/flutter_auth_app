import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    primary: const Color.fromRGBO(158, 158, 158, 1),
    secondary: Colors.grey.shade200,
    tertiary: Colors.white,
    inversePrimary: Colors.grey.shade900
  ),

  scaffoldBackgroundColor: Colors.grey.shade300
);