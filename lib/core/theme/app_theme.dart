import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';

/// Go Tawee Merchant App Theme Configuration
/// Implements the design system from specifications
class AppTheme {
  /// Light theme for the application
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _lightColorScheme,
      textTheme: GoogleFonts.poppinsTextTheme(_textTheme),
      appBarTheme: _appBarTheme,
      cardTheme: _cardTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textButtonTheme: _textButtonTheme,
      inputDecorationTheme: _inputDecorationTheme,
      bottomNavigationBarTheme: _bottomNavigationBarTheme,
      chipTheme: _chipTheme,
      dividerTheme: _dividerTheme,
      scaffoldBackgroundColor: AppColors.porcelain,
      fontFamily: GoogleFonts.poppins().fontFamily,
    );
  }

  /// Color scheme for light theme
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.turfGreen,
    onPrimary: Colors.white,
    secondary: AppColors.lightGold,
    onSecondary: AppColors.evergreen,
    tertiary: AppColors.amberFlame,
    onTertiary: AppColors.evergreen,
    error: AppColors.merchantDanger,
    onError: Colors.white,
    surface: AppColors.surfacePrimary,
    onSurface: AppColors.evergreen,
    surfaceContainerHighest: AppColors.surfaceSecondary,
    outline: AppColors.borderMedium,
    outlineVariant: AppColors.borderLight,
  );

  /// Text theme configuration
  static TextTheme get _textTheme {
    return TextTheme(
      // Display styles (H1-H3)
      displayLarge: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH1,
        fontWeight: AppTypography.bold,
        height: AppTypography.lineHeightH1,
        color: AppColors.evergreen,
      ),
      displayMedium: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH2,
        fontWeight: AppTypography.bold,
        height: AppTypography.lineHeightH2,
        color: AppColors.evergreen,
      ),
      displaySmall: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH3,
        fontWeight: AppTypography.semiBold,
        height: AppTypography.lineHeightH3,
        color: AppColors.evergreen,
      ),
      
      // Headline styles (H4-H5)
      headlineMedium: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH4,
        fontWeight: AppTypography.semiBold,
        height: AppTypography.lineHeightH4,
        color: AppColors.evergreen,
      ),
      headlineSmall: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH5,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightH5,
        color: AppColors.evergreen,
      ),
      
      // Title styles
      titleLarge: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeH4,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightH4,
        color: AppColors.evergreen,
      ),
      titleMedium: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodyLg,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightBody,
        color: AppColors.evergreen,
      ),
      titleSmall: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBody,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightBody,
        color: AppColors.evergreen,
      ),
      
      // Body styles
      bodyLarge: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodyLg,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightBody,
        color: AppColors.evergreen,
      ),
      bodyMedium: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBody,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightBody,
        color: AppColors.evergreen,
      ),
      bodySmall: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodySm,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightBodySm,
        color: AppColors.evergreen,
      ),
      
      // Label styles
      labelLarge: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeButton,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightButton,
        color: AppColors.evergreen,
      ),
      labelMedium: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodySm,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightBodySm,
        color: AppColors.evergreen,
      ),
      labelSmall: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeCaption,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightCaption,
        color: AppColors.evergreen,
      ),
    );
  }

  /// App bar theme
  static AppBarTheme get _appBarTheme {
    return AppBarTheme(
      backgroundColor: AppColors.surfacePrimary,
      foregroundColor: AppColors.evergreen,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppDimensions.headerTitleSize,
        fontWeight: AppTypography.semiBold,
        color: AppColors.evergreen,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.evergreen,
        size: AppDimensions.headerIconSize,
      ),
    );
  }

  /// Card theme
  static CardThemeData get _cardTheme {
    return CardThemeData(
      color: AppColors.surfacePrimary,
      shadowColor: AppColors.shadowLight,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
      ),
      margin: const EdgeInsets.all(AppDimensions.elementSpacing),
    );
  }

  /// Elevated button theme
  static ElevatedButtonThemeData get _elevatedButtonTheme {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.turfGreen,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, AppDimensions.buttonHeightMd),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.buttonHorizontalPadding,
          vertical: AppDimensions.buttonPadding,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        ),
        textStyle: const TextStyle(
          fontFamily: AppTypography.primaryFontFamily,
          fontSize: AppTypography.fontSizeButton,
          fontWeight: AppTypography.medium,
        ),
      ),
    );
  }

  /// Outlined button theme
  static OutlinedButtonThemeData get _outlinedButtonTheme {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.turfGreen,
        minimumSize: const Size(0, AppDimensions.buttonHeightMd),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.buttonHorizontalPadding,
          vertical: AppDimensions.buttonPadding,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        ),
        side: const BorderSide(
          color: AppColors.turfGreen,
          width: AppDimensions.inputBorderWidth,
        ),
        textStyle: const TextStyle(
          fontFamily: AppTypography.primaryFontFamily,
          fontSize: AppTypography.fontSizeButton,
          fontWeight: AppTypography.medium,
        ),
      ),
    );
  }

  /// Text button theme
  static TextButtonThemeData get _textButtonTheme {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.turfGreen,
        minimumSize: const Size(0, AppDimensions.buttonHeightMd),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.buttonHorizontalPadding,
          vertical: AppDimensions.buttonPadding,
        ),
        textStyle: const TextStyle(
          fontFamily: AppTypography.primaryFontFamily,
          fontSize: AppTypography.fontSizeButton,
          fontWeight: AppTypography.medium,
        ),
      ),
    );
  }

  /// Input decoration theme
  static InputDecorationTheme get _inputDecorationTheme {
    return InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfacePrimary,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.inputHorizontalPadding,
        vertical: AppDimensions.inputPadding,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        borderSide: const BorderSide(
          color: AppColors.borderMedium,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        borderSide: const BorderSide(
          color: AppColors.borderMedium,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        borderSide: const BorderSide(
          color: AppColors.turfGreen,
          width: AppDimensions.inputFocusBorderWidth,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        borderSide: const BorderSide(
          color: AppColors.merchantDanger,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        borderSide: const BorderSide(
          color: AppColors.merchantDanger,
          width: AppDimensions.inputFocusBorderWidth,
        ),
      ),
      hintStyle: const TextStyle(
        color: AppColors.statusOffline,
        fontSize: AppTypography.fontSizeInput,
        fontWeight: AppTypography.regular,
      ),
      labelStyle: const TextStyle(
        color: AppColors.evergreen,
        fontSize: AppTypography.fontSizeBody,
        fontWeight: AppTypography.medium,
      ),
    );
  }

  /// Bottom navigation bar theme
  static BottomNavigationBarThemeData get _bottomNavigationBarTheme {
    return const BottomNavigationBarThemeData(
      backgroundColor: AppColors.surfacePrimary,
      selectedItemColor: AppColors.turfGreen,
      unselectedItemColor: AppColors.statusOffline,
      selectedLabelStyle: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodySm,
        fontWeight: AppTypography.medium,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodySm,
        fontWeight: AppTypography.regular,
      ),
      type: BottomNavigationBarType.fixed,
    );
  }

  /// Chip theme
  static ChipThemeData get _chipTheme {
    return ChipThemeData(
      backgroundColor: AppColors.surfaceSecondary,
      selectedColor: AppColors.lightGold,
      disabledColor: AppColors.surfaceTertiary,
      labelStyle: const TextStyle(
        fontFamily: AppTypography.primaryFontFamily,
        fontSize: AppTypography.fontSizeBodySm,
        fontWeight: AppTypography.medium,
        color: AppColors.evergreen,
      ),
      side: const BorderSide(color: AppColors.borderLight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.statusBadgeRadius),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.statusBadgeHorizontalPadding,
        vertical: AppDimensions.statusBadgeVerticalPadding,
      ),
    );
  }

  /// Divider theme
  static DividerThemeData get _dividerTheme {
    return const DividerThemeData(
      color: AppColors.borderLight,
      thickness: 1,
      space: AppDimensions.elementSpacing,
    );
  }

  /// Custom text styles for specific use cases
  static TextStyle get codeTextStyle {
    return const TextStyle(
      fontFamily: AppTypography.monoFontFamily,
      fontSize: AppTypography.fontSizeCode,
      fontWeight: AppTypography.regular,
      height: 1.4,
      color: AppColors.evergreen,
    );
  }

  /// Status badge text style
  static TextStyle get statusBadgeTextStyle {
    return const TextStyle(
      fontFamily: AppTypography.primaryFontFamily,
      fontSize: AppTypography.fontSizeBodySm,
      fontWeight: AppTypography.medium,
      height: 1.0,
    );
  }

  /// Chart label text style
  static TextStyle get chartLabelTextStyle {
    return const TextStyle(
      fontFamily: AppTypography.primaryFontFamily,
      fontSize: AppTypography.fontSizeCaption,
      fontWeight: AppTypography.regular,
      color: AppColors.chartText,
    );
  }
}