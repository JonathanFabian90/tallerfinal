
import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFFE65100);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
  );
}
