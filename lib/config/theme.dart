import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hajj_tracking_app/config/constants.dart';
import 'colors.dart';
class AppTheme {

  static ThemeData themeData(BuildContext context) {

    return ThemeData(
      useMaterial3: false,
      primaryColor: colorPrimary,
      focusColor: colorPrimary,
      dividerColor: Colors.transparent,
      cardTheme: CardThemeData(surfaceTintColor: Colors.white),
      fontFamily: Constants.appFontFamily,
      textSelectionTheme: const TextSelectionThemeData(
          cursorColor: colorPrimary,
        selectionHandleColor: colorPrimary,
      ),

      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: colorPrimary,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        iconTheme: const IconThemeData(color: colorPrimaryDark, size: 24),
        titleTextStyle:  TextStyle(
          fontSize: 20,
          color: colorPrimaryDark,
          fontFamily: Constants.appFontFamily,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      iconTheme: const IconThemeData(color: colorPrimaryDark),
      colorScheme: ThemeData().colorScheme.copyWith(
        primary: colorPrimary,
        secondary: colorAccent,
        brightness: Brightness.light,
      ),
      buttonTheme: Theme.of(context).buttonTheme.copyWith(colorScheme: const ColorScheme.light()),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: colorPrimaryDark,
        contentTextStyle: const TextStyle(fontFamily: Constants.appFontFamily, color: Colors.white),
      ),

    );
  }
}
