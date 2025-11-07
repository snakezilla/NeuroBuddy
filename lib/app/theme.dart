import 'package:flutter/material.dart';

ThemeData buildAppTheme() {
  final base = ThemeData.light(useMaterial3: true);
  const seed = Color(0xFF3D5AFE);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: Colors.white,
    textTheme: base.textTheme.apply(
      fontFamily: 'SF Pro Display',
      bodyColor: Colors.black87,
      displayColor: Colors.black87,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(200, 56),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
