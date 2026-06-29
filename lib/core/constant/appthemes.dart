import 'package:flutter/material.dart';
import 'color.dart';
// Dark primary color #F57C00
// Light primary color #FFE0B2
// primary color #FF9800

// Text / Icons #212121
// Accent color #607D8B
// Primary text #212121
// Secondary text #BDBDBD
// Divider color #BDBDBD
ThemeData themeEnglish = ThemeData(
  colorScheme: ThemeData().colorScheme.copyWith(
        primary: AppColor.primaryColor,
        // onPrimary: AppColor.primaryColor,
        secondary: AppColor.primaryColor,
      ),
  textSelectionTheme: const TextSelectionThemeData(
    selectionHandleColor: AppColor.primaryColor,
  ),
  fontFamily: "PlayfairDisplay",
  textTheme: const TextTheme().copyWith(
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displayLarge	57.0	regular	 64.0		0.0	    400
    displayLarge: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      color: AppColor.black,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displayMedium	45.0	regular	 52.0		0.0	    400

    displayMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 26,
      color: AppColor.black,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displaySmall	45.0	regular	 52.0		0.0	    400

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineLarge	32.0	regular	 40.0		0.0	    400

    // NAME		        SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineMedium	28.0	regular	 36.0		0.0	    400
    headlineMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: AppColor.black,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineSmall	24.0	regular	 32.0		0.0	    400
    headlineSmall: const TextStyle().copyWith(
      fontSize: 18,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleLarge	  22.0	medium	 28.0		0.0	    400
    titleLarge: const TextStyle().copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleMedium	  16.0	medium	 24.0		0.15	  500
    titleMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleSmall	  14.0	medium	 20.0		0.1	    500
    titleSmall: const TextStyle().copyWith(
      fontWeight: FontWeight.w600,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelLarge	  14.0	medium	 20.0		0.1	    500
    labelLarge: const TextStyle().copyWith(
        // fontSize: 16,
        letterSpacing: 1.5,
        fontWeight: FontWeight.w900,
        color: AppColor.secondaryTextColor),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelMedium	  12.0	medium	 16.0		0.5	    500
    labelMedium: const TextStyle(fontSize: 14, color: AppColor.black),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelSmall	  11.0	medium	 16.0		0.5	    500
    labelSmall: const TextStyle(
        // fontSize: 13,
        color: AppColor.secondaryTextColor,
        fontWeight: FontWeight.w900),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodyLarge	    16.0	regular	 24.0		0.15	  400
    bodyLarge: const TextStyle().copyWith(
        fontSize: 14, fontWeight: FontWeight.w600, color: AppColor.black
        // fontWeight: FontWeight.bold,
        // fontSize: 16,
        // color: const Color.fromARGB(255, 0, 0, 0),
        // height: 2,
        ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodyMedium	  14.0	regular	 20.0		0.25	  400

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodySmall	    12.0	regular	 16.0		0.4	    400
  ),
  primaryColor: Colors.blue,
  expansionTileTheme: const ExpansionTileThemeData(
    collapsedIconColor: AppColor.primaryColor,
    collapsedTextColor: AppColor.primaryColor,
  ),
  timePickerTheme: const TimePickerThemeData().copyWith(
    inputDecorationTheme: const InputDecorationTheme(
      activeIndicatorBorder: BorderSide(color: AppColor.primaryColor),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
      floatingLabelStyle: TextStyle(color: AppColor.primaryColor),
      hintStyle: TextStyle(color: AppColor.primaryColor),
      contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      focusColor: AppColor.primaryColor,
      outlineBorder: BorderSide(color: AppColor.primaryColor),
    ),
    cancelButtonStyle: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor:
          WidgetStateProperty.all<Color>(AppColor.primaryColorLight),
      backgroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    timeSelectorSeparatorColor:
        WidgetStateProperty.all<Color>(AppColor.primaryColor),
    hourMinuteTextColor: AppColor.primaryColor,
    dialBackgroundColor: AppColor.primaryColorLight,
    dialHandColor: AppColor.primaryColor,
    dayPeriodTextColor: AppColor.primaryColor,
    helpTextStyle: const TextStyle(
      color: AppColor.primaryColor,
    ),
  ),
  datePickerTheme: const DatePickerThemeData().copyWith(
    inputDecorationTheme: const InputDecorationTheme(
      activeIndicatorBorder: BorderSide(color: AppColor.primaryColor),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
      floatingLabelStyle: TextStyle(color: AppColor.primaryColor),
      hintStyle: TextStyle(color: AppColor.primaryColor),
      contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      focusColor: AppColor.primaryColor,
      outlineBorder: BorderSide(color: AppColor.primaryColor),
    ),
    dayOverlayColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    rangeSelectionOverlayColor:
        WidgetStateProperty.all<Color>(AppColor.primaryColor),
    todayBackgroundColor: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primaryColor;
        }
        return null;
      },
    ),
    cancelButtonStyle: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor:
          WidgetStateProperty.all<Color>(AppColor.primaryColorLight),
      backgroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    rangePickerHeaderBackgroundColor: AppColor.primaryColor,
    dayBackgroundColor: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primaryColor;
        }
        return null;
      },
    ),
  ),
  appBarTheme: const AppBarTheme().copyWith(
    backgroundColor: AppColor.primaryColorDark,
    foregroundColor: AppColor.primaryColorLight,
    elevation: 0.0,
    centerTitle: true,
    titleTextStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      fontFamily: "PlayfairDisplay",
      color: AppColor.primaryColorLight,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData().copyWith(
    foregroundColor: AppColor.primaryColorLight,
    backgroundColor: AppColor.primaryColorDark,
    shape: const CircleBorder(side: BorderSide.none),
  ),
);

ThemeData themeArabic = ThemeData(
  colorScheme: ThemeData().colorScheme.copyWith(
        secondary: AppColor.primaryColor,
        primary: AppColor.primaryColor,
        // onPrimary: AppColor.primaryColor,
      ),
  textSelectionTheme: const TextSelectionThemeData(
    selectionHandleColor: AppColor.primaryColor,
  ),
  fontFamily: "Cairo",
  textTheme: const TextTheme().copyWith(
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displayLarge	57.0	regular	 64.0		0.0	    400
    displayLarge: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      color: AppColor.black,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displayMedium	45.0	regular	 52.0		0.0	    400
    displayMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 26,
      color: AppColor.black,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //displaySmall	45.0	regular	 52.0		0.0	    400

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineLarge	32.0	regular	 40.0		0.0	    400

    // NAME		        SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineMedium	28.0	regular	 36.0		0.0	    400
    headlineMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 18,
      color: AppColor.black,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //headlineSmall	24.0	regular	 32.0		0.0	    400
    headlineSmall: const TextStyle().copyWith(
      fontSize: 18,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleLarge	  22.0	medium	 28.0		0.0	    400
    titleLarge: const TextStyle().copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleMedium	  16.0	medium	 24.0		0.15	  500
    titleMedium: const TextStyle().copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 20,
    ),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //titleSmall	  14.0	medium	 20.0		0.1	    500

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelLarge	  14.0	medium	 20.0		0.1	    500
    labelLarge: const TextStyle().copyWith(
        // fontSize: 16,
        letterSpacing: 1.5,
        fontWeight: FontWeight.w900,
        color: AppColor.secondaryTextColor),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelMedium	  12.0	medium	 16.0		0.5	    500
    labelMedium:
        const TextStyle().copyWith(fontSize: 14, color: AppColor.black),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //labelSmall	  11.0	medium	 16.0		0.5	    500
    labelSmall: const TextStyle(
        // fontSize: 13,
        color: AppColor.secondaryTextColor,
        fontWeight: FontWeight.w900),
    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodyLarge	    16.0	regular	 24.0		0.15	  400
    bodyLarge:
        const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w600
            // fontWeight: FontWeight.bold,
            // fontSize: 16,
            // color: AppColor.gray,
            // height: 2,
            ),

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodyMedium	  14.0	regular	 20.0		0.25	  400

    // NAME		      SIZE	WEIGHT	 Line   height	SPACING	WEIGHT
    //bodySmall	    12.0	regular	 16.0		0.4	    400
  ),
  primaryColor: Colors.blue,
  expansionTileTheme: const ExpansionTileThemeData(
    collapsedIconColor: AppColor.black,
    collapsedTextColor: AppColor.black,
  ),
  timePickerTheme: const TimePickerThemeData().copyWith(
    inputDecorationTheme: const InputDecorationTheme(
      activeIndicatorBorder: BorderSide(color: AppColor.primaryColor),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
      floatingLabelStyle: TextStyle(color: AppColor.primaryColor),
      hintStyle: TextStyle(color: AppColor.primaryColor),
      contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      focusColor: AppColor.primaryColor,
      outlineBorder: BorderSide(color: AppColor.primaryColor),
    ),
    cancelButtonStyle: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor:
          WidgetStateProperty.all<Color>(AppColor.primaryColorLight),
      backgroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    timeSelectorSeparatorColor:
        WidgetStateProperty.all<Color>(AppColor.primaryColor),
    hourMinuteTextColor: AppColor.primaryColor,
    dialBackgroundColor: AppColor.primaryColorLight,
    dialHandColor: AppColor.primaryColor,
    dayPeriodTextColor: AppColor.primaryColor,
    helpTextStyle: const TextStyle(
      color: AppColor.primaryColor,
    ),
  ),
  datePickerTheme: const DatePickerThemeData().copyWith(
    inputDecorationTheme: const InputDecorationTheme(
      activeIndicatorBorder: BorderSide(color: AppColor.primaryColor),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColor.primaryColor),
      ),
      floatingLabelStyle: TextStyle(color: AppColor.primaryColor),
      hintStyle: TextStyle(color: AppColor.primaryColor),
      contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      focusColor: AppColor.primaryColor,
      outlineBorder: BorderSide(color: AppColor.primaryColor),
    ),
    dayOverlayColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    rangeSelectionOverlayColor:
        WidgetStateProperty.all<Color>(AppColor.primaryColor),
    todayBackgroundColor: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primaryColor;
        }
        return null;
      },
    ),
    cancelButtonStyle: ButtonStyle(
      foregroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor:
          WidgetStateProperty.all<Color>(AppColor.primaryColorLight),
      backgroundColor: WidgetStateProperty.all<Color>(AppColor.primaryColor),
    ),
    rangePickerHeaderBackgroundColor: AppColor.primaryColor,
    dayBackgroundColor: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primaryColor;
        }
        return null;
      },
    ),
  ),
  appBarTheme: const AppBarTheme().copyWith(
    backgroundColor: AppColor.primaryColorDark,
    foregroundColor: AppColor.primaryColorLight,
    elevation: 0.0,
    centerTitle: true,
    titleTextStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      fontFamily: "Cairo",
      color: Color.fromARGB(255, 250, 239, 238),
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData().copyWith(
    foregroundColor: AppColor.primaryColorLight,
    backgroundColor: AppColor.primaryColorDark,
    shape: const CircleBorder(side: BorderSide.none),
  ),
);
