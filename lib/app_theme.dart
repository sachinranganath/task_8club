import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const text1 = Color(0xFFFFFFFF);
  static const text2 = Color(0xB8FFFFFF);
  static const text3 = Color(0x7AFFFFFF);
  static const text4 = Color(0x3DFFFFFF);

  static const base1 = Color(0xFF101010);
  static const base2 = Color(0xFF151515);

  static const surfaceWhite1 = Color(0x05FFFFFF);
  static const surfaceWhite2 = Color(0x0DFFFFFF);
  static const surfaceBlack1 = Color(0xE5101010);
  static const surfaceBlack2 = Color(0xB2101010);
  static const surfaceBlack3 = Color(0x80101010);

  static const primaryAccent = Color(0xFF919BFF);
  static const secondaryAccent = Color(0xFF5961FF);
  static const positive = Color(0xFF76FF6B);
  static const negative = Color(0xFFC22743);

  static const border1 = Color(0x14FFFFFF);
  static const border2 = Color(0x29FFFFFF);
  static const border3 = Color(0x3DFFFFFF);
}

class AppTheme {
  static ThemeData dark() {
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.spaceGrotesk(
        fontSize: 35,
        fontWeight: FontWeight.bold,
        height: 1.4,
        letterSpacing: -0.02 * 35,
        color: AppColors.text1,
      ),

      headlineMedium: GoogleFonts.spaceGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: AppColors.text1,
      ),
      headlineLarge: GoogleFonts.spaceGrotesk(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        height: 1.4,
        letterSpacing: -0.02 * 30,
        color: AppColors.text1,
      ),

      bodyLarge: GoogleFonts.spaceGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.text2,
      ),

      bodyMedium: GoogleFonts.spaceGrotesk(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.text3,
      ),

      labelLarge: GoogleFonts.spaceGrotesk(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.text1,
      ),
    );

    final colorScheme = const ColorScheme.dark(
      primary: AppColors.primaryAccent,
      secondary: AppColors.secondaryAccent,
      background: AppColors.base1,
      surface: AppColors.surfaceBlack2,
      error: AppColors.negative,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onBackground: AppColors.text1,
      onSurface: AppColors.text1,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.base1,
      canvasColor: AppColors.base1,
      textTheme: textTheme,
      iconTheme: const IconThemeData(color: AppColors.text3),
      dividerColor: AppColors.border1,
      visualDensity: VisualDensity.adaptivePlatformDensity,

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.base1,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.text1),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceBlack2,
        hintStyle: GoogleFonts.spaceGrotesk(
          fontSize: 14,
          color: AppColors.text4,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primaryAccent),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(52)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),

          backgroundColor: WidgetStateProperty.resolveWith((states) {
            final enabled = !states.contains(WidgetState.disabled);
            return enabled ? AppColors.surfaceBlack2 : AppColors.surfaceBlack3;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            final enabled = !states.contains(WidgetState.disabled);
            return enabled ? AppColors.text1 : AppColors.text3;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            final enabled = !states.contains(WidgetState.disabled);
            return BorderSide(
              color: enabled ? AppColors.border2 : AppColors.border1,
            );
          }),
          textStyle: WidgetStateProperty.all(textTheme.labelLarge),
          overlayColor: WidgetStateProperty.all(
            AppColors.primaryAccent.withOpacity(0.08),
          ),
        ),
      ),

      bottomAppBarTheme: const BottomAppBarTheme(
        color: AppColors.base1,
        elevation: 0,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(),
    );
  }
}
