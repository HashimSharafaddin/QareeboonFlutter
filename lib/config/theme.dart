import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
class AppTheme {

  static ThemeData themeData(BuildContext context) {

    return ThemeData(
      useMaterial3: false,
      primaryColor: colorPrimary,
      focusColor: colorPrimary,
      dividerColor: Colors.transparent,
      cardTheme: CardTheme(surfaceTintColor: Colors.white),

      textSelectionTheme: const TextSelectionThemeData(
          cursorColor: colorPrimary,
        selectionHandleColor: colorPrimary,
      ),

      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: colorPrimary,
        elevation: 0,
      ),
      iconTheme: const IconThemeData(color: colorPrimaryDark),
      colorScheme: ThemeData().colorScheme.copyWith(

        primary: colorPrimary,
        secondary: colorAccent,
        brightness: Brightness.light,
      ),

      buttonTheme: Theme.of(context).buttonTheme.copyWith(colorScheme: const ColorScheme.light()),
    );
  }
}
