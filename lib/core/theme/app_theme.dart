import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppTheme {
  static PinTheme defaultPinTheme = PinTheme(
    width: 56,
    height: 56,
    textStyle: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: const Color(0XFF1E293B),
    ),
    decoration: BoxDecoration(
      color: Colors.transparent,
      border: Border.all(color: AppColors.fieldFocusedBorder),
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static PinTheme focusedPinTheme = defaultPinTheme.copyDecorationWith(
    border: Border.all(color: AppColors.fieldFocusedBorder),
    borderRadius: BorderRadius.circular(8),
  );

  static PinTheme submittedPinTheme = defaultPinTheme.copyWith(
    decoration: defaultPinTheme.decoration?.copyWith(
      color: Colors.transparent,
    ),
  );
  static PinTheme errorPinTheme = defaultPinTheme.copyWith(
    decoration: defaultPinTheme.decoration?.copyWith(
      color: Colors.transparent,
      border: Border.all(color: AppColors.error),
    ),
  );
  static TextStyle errorPinTextStyle = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );
  static ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      unselectedLabelStyle: GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: const Color(0XFFCBD5E1),
      ),
      selectedLabelStyle: GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: AppColors.primaryVariant,
      ),
    ),
    tabBarTheme: TabBarThemeData(
      
      dividerHeight: 0,
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorColor: AppColors.primaryVariant,
      labelStyle: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryVariant,
      ),
      unselectedLabelStyle: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: const Color(0XFF64748B),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.outlinebuttonRadius,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      checkColor: MaterialStateProperty.all(Colors.white),
      fillColor: MaterialStateProperty.all(AppColors.primary),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          decoration: TextDecoration.underline,
        ),
        foregroundColor: AppColors.primary,
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(

      
        headlineLarge: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      
        titleSmall: GoogleFonts.poppins(
          fontSize: 16,
          color: AppColors.primaryVariant,
          fontWeight: FontWeight.w500,
        ),
        labelLarge: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: GoogleFonts.poppins(
          fontSize: 14,
          color: const Color(0XFF64748B),
          fontWeight: FontWeight.w400,
        ),
       
        headlineMedium: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        bodyMedium: GoogleFonts.poppins(
          fontSize: 16,
        ),
        displaySmall: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: const Color(0XFF475569),
        )),
    useMaterial3: true,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: const Color(0XFFBFDBFE),
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.buttonRadius,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: const Color(0XFFF1F5F9),
      suffixIconColor: const Color(0XFFCBD5E1),
      labelStyle: GoogleFonts.poppins(
        fontSize: 16,
        color: const Color(0XFF475569),
      ),
      hintStyle: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: const Color(0XFF94A3B8),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.inputRadius,
        ),
      ),
    ),
  );
}
