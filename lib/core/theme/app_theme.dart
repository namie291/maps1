import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light theme colors (from light.json)
  static const Color lightBackground = Color(0xFFF7F5F5);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightPrimary = Color(0xFF1C2A40);
  static const Color lightSecondary = Color(0xFF2B3A55);
  static const Color lightAccent = Color(0xFF007AFF);
  static const Color lightOnSurface = Color(0xFF1C1C1E);
  static const Color lightOnBackground = Color(0xFF1C1C1E);
  static const Color lightError = Color(0xFFD32F2F);
  static const Color lightSuccess = Color(0xFF388E3C);
  static const Color lightWarning = Color(0xFFF57C00);
  static const Color lightDivider = Color(0xFFE0E0E0);

  // Dark theme colors (from dark.json)
  static const Color darkBackground = Color(0xFF143D48);
  static const Color darkSurface = Color(0xFF1C2A40);
  static const Color darkPrimary = Color(0xFFF7F5F5);
  static const Color darkSecondary = Color(0xFFBBECD8);
  static const Color darkAccent = Color(0xFF0A84FF);
  static const Color darkOnSurface = Color(0xFFF5F5F5);
  static const Color darkOnBackground = Color(0xFFF5F5F5);
  static const Color darkError = Color(0xFFEF5350);
  static const Color darkSuccess = Color(0xFF66BB6A);
  static const Color darkWarning = Color(0xFFFFA726);
  static const Color darkDivider = Color(0xFF3A3A3C);

  // Forest green from map styles
  static const Color forestGreen = Color(0xFF143D48);
  static const Color forestGreenLight = Color(0xFF1C4854);
  static const Color landColor = Color(0xFF1C4854);

  static ThemeData get lightTheme {
    final ColorScheme colorScheme = const ColorScheme.light(
      primary: lightPrimary,
      secondary: lightSecondary,
      surface: lightSurface,
      background: lightBackground,
      error: lightError,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: lightOnSurface,
      onBackground: lightOnBackground,
      onError: Colors.white,
    );

    final TextTheme textTheme = GoogleFonts.googleSansFlexTextTheme().copyWith(
      displayLarge: GoogleFonts.googleSansFlex(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: lightOnBackground,
        height: 1.12,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.googleSansFlex(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: lightOnBackground,
        height: 1.16,
        letterSpacing: 0,
      ),
      displaySmall: GoogleFonts.googleSansFlex(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: lightOnBackground,
        height: 1.22,
        letterSpacing: 0,
      ),
      headlineLarge: GoogleFonts.googleSansFlex(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: lightOnBackground,
        height: 1.25,
        letterSpacing: 0,
      ),
      headlineMedium: GoogleFonts.googleSansFlex(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: lightOnBackground,
        height: 1.29,
        letterSpacing: 0,
      ),
      headlineSmall: GoogleFonts.googleSansFlex(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: lightOnBackground,
        height: 1.33,
        letterSpacing: 0,
      ),
      titleLarge: GoogleFonts.googleSansFlex(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: lightOnBackground,
        height: 1.27,
        letterSpacing: 0,
      ),
      titleMedium: GoogleFonts.googleSansFlex(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: lightOnBackground,
        height: 1.50,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: lightOnBackground,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      bodyLarge: GoogleFonts.googleSansFlex(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: lightOnSurface,
        height: 1.50,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: lightOnSurface,
        height: 1.43,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.googleSansFlex(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: lightOnSurface.withOpacity(0.6),
        height: 1.33,
        letterSpacing: 0.4,
      ),
      labelLarge: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: lightOnSurface,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.googleSansFlex(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: lightOnSurface,
        height: 1.33,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.googleSansFlex(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: lightOnSurface.withOpacity(0.6),
        height: 1.45,
        letterSpacing: 0.5,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: lightBackground,
      canvasColor: lightSurface,
      cardColor: lightSurface,
      dividerColor: lightDivider,
      appBarTheme: AppBarTheme(
        backgroundColor: lightSurface,
        foregroundColor: lightOnSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: lightSurface,
        selectedItemColor: lightPrimary,
        unselectedItemColor: lightOnSurface.withOpacity(0.6),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: textTheme.labelSmall,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: lightSurface,
        indicatorColor: lightPrimary.withOpacity(0.1),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: lightPrimary,
            );
          }
          return textTheme.labelSmall?.copyWith(
            color: lightOnSurface.withOpacity(0.6),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: lightPrimary, size: 24);
          }
          return IconThemeData(color: lightOnSurface.withOpacity(0.6), size: 24);
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: lightPrimary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: lightPrimary,
          side: const BorderSide(color: lightPrimary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: lightPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: lightDivider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: lightDivider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: lightError),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: textTheme.bodyMedium?.copyWith(color: lightOnSurface.withOpacity(0.6)),
        hintStyle: textTheme.bodyMedium?.copyWith(color: lightOnSurface.withOpacity(0.38)),
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(8),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        modalBackgroundColor: lightSurface,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: lightSurface,
        selectedColor: lightPrimary.withOpacity(0.1),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: lightPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: lightDivider),
        ),
        brightness: Brightness.light,
      ),
      dividerTheme: DividerThemeData(
        color: lightDivider,
        thickness: 1,
        space: 1,
      ),
      iconTheme: IconThemeData(
        color: lightOnSurface,
        size: 24,
      ),
      primaryIconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: lightPrimary,
        linearTrackColor: lightPrimary.withOpacity(0.2),
        circularTrackColor: lightPrimary.withOpacity(0.2),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: lightPrimary,
        inactiveTrackColor: lightPrimary.withOpacity(0.2),
        thumbColor: lightPrimary,
        overlayColor: lightPrimary.withOpacity(0.1),
        valueIndicatorColor: lightPrimary,
        valueIndicatorTextStyle: textTheme.labelSmall?.copyWith(color: Colors.white),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return lightPrimary;
          }
          return lightOnSurface.withOpacity(0.4);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return lightPrimary.withOpacity(0.5);
          }
          return lightOnSurface.withOpacity(0.2);
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return lightPrimary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        side: BorderSide(color: lightDivider, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return lightPrimary;
          }
          return lightDivider;
        }),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: lightOnSurface.withOpacity(0.9),
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: textTheme.bodySmall?.copyWith(color: lightSurface),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        preferBelow: true,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: lightOnSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: lightSurface),
        actionTextColor: lightAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
      ),
    );
  }

  static ThemeData get darkTheme {
    final ColorScheme colorScheme = const ColorScheme.dark(
      primary: darkPrimary,
      secondary: darkSecondary,
      surface: darkSurface,
      background: darkBackground,
      error: darkError,
      onPrimary: darkBackground,
      onSecondary: darkBackground,
      onSurface: darkOnSurface,
      onBackground: darkOnBackground,
      onError: darkBackground,
    );

    final TextTheme textTheme = GoogleFonts.googleSansFlexTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.googleSansFlex(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: darkOnBackground,
        height: 1.12,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.googleSansFlex(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: darkOnBackground,
        height: 1.16,
        letterSpacing: 0,
      ),
      displaySmall: GoogleFonts.googleSansFlex(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: darkOnBackground,
        height: 1.22,
        letterSpacing: 0,
      ),
      headlineLarge: GoogleFonts.googleSansFlex(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: darkOnBackground,
        height: 1.25,
        letterSpacing: 0,
      ),
      headlineMedium: GoogleFonts.googleSansFlex(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: darkOnBackground,
        height: 1.29,
        letterSpacing: 0,
      ),
      headlineSmall: GoogleFonts.googleSansFlex(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: darkOnBackground,
        height: 1.33,
        letterSpacing: 0,
      ),
      titleLarge: GoogleFonts.googleSansFlex(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: darkOnBackground,
        height: 1.27,
        letterSpacing: 0,
      ),
      titleMedium: GoogleFonts.googleSansFlex(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: darkOnBackground,
        height: 1.50,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: darkOnBackground,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      bodyLarge: GoogleFonts.googleSansFlex(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: darkOnSurface,
        height: 1.50,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: darkOnSurface,
        height: 1.43,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.googleSansFlex(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: darkOnSurface.withOpacity(0.6),
        height: 1.33,
        letterSpacing: 0.4,
      ),
      labelLarge: GoogleFonts.googleSansFlex(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: darkOnSurface,
        height: 1.43,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.googleSansFlex(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: darkOnSurface,
        height: 1.33,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.googleSansFlex(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: darkOnSurface.withOpacity(0.6),
        height: 1.45,
        letterSpacing: 0.5,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: darkBackground,
      canvasColor: darkSurface,
      cardColor: darkSurface,
      dividerColor: darkDivider,
      appBarTheme: AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: darkOnSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: darkPrimary,
        unselectedItemColor: darkOnSurface.withOpacity(0.6),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: textTheme.labelSmall,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        indicatorColor: darkPrimary.withOpacity(0.1),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: darkPrimary,
            );
          }
          return textTheme.labelSmall?.copyWith(
            color: darkOnSurface.withOpacity(0.6),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: darkPrimary, size: 24);
          }
          return IconThemeData(color: darkOnSurface.withOpacity(0.6), size: 24);
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkPrimary,
          foregroundColor: darkBackground,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: darkPrimary,
          foregroundColor: darkBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: darkPrimary,
          side: const BorderSide(color: darkPrimary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: darkPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: darkDivider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: darkDivider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: darkError),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: textTheme.bodyMedium?.copyWith(color: darkOnSurface.withOpacity(0.6)),
        hintStyle: textTheme.bodyMedium?.copyWith(color: darkOnSurface.withOpacity(0.38)),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(8),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        titleTextStyle: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        modalBackgroundColor: darkSurface,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: darkSurface,
        selectedColor: darkPrimary.withOpacity(0.1),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: darkPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: darkDivider),
        ),
        brightness: Brightness.dark,
      ),
      dividerTheme: DividerThemeData(
        color: darkDivider,
        thickness: 1,
        space: 1,
      ),
      iconTheme: IconThemeData(
        color: darkOnSurface,
        size: 24,
      ),
      primaryIconTheme: IconThemeData(
        color: darkBackground,
        size: 24,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: darkPrimary,
        linearTrackColor: darkPrimary.withOpacity(0.2),
        circularTrackColor: darkPrimary.withOpacity(0.2),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: darkPrimary,
        inactiveTrackColor: darkPrimary.withOpacity(0.2),
        thumbColor: darkPrimary,
        overlayColor: darkPrimary.withOpacity(0.1),
        valueIndicatorColor: darkPrimary,
        valueIndicatorTextStyle: textTheme.labelSmall?.copyWith(color: darkBackground),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return darkPrimary;
          }
          return darkOnSurface.withOpacity(0.4);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return darkPrimary.withOpacity(0.5);
          }
          return darkOnSurface.withOpacity(0.2);
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return darkPrimary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(darkBackground),
        side: BorderSide(color: darkDivider, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return darkPrimary;
          }
          return darkDivider;
        }),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: darkOnSurface.withOpacity(0.9),
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: textTheme.bodySmall?.copyWith(color: darkSurface),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        preferBelow: true,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: darkOnSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: darkSurface),
        actionTextColor: darkAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
      ),
    );
  }
}