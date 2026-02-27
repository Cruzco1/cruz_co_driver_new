// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AppColors {
  //00342c
  static const Color PRIMARY_COLOR = Color(0xFF40B6EE);
  static const Color colorForStorySet = Color(0xffE5A80B);
  static const Color PRIMARY_COLOR_LIGHT = Color(0xffA5D4D6);
  static const Color LIGHT_GREY_COLOR = Color(0xFFEFEFF7);
  static const Color BLACK = Color(0xff000000);
  static const Color GRAY = Color(0xff959595);
  static const Color TRANSPARENT_COLOR = Colors.transparent;
  static const Color YELLOW_COLOR = Color(0xFFFCD23D);
  static const Color ORGANE_COLOR = Color(0xFFFF934D);
  static const Color PINK_COLOR = Color(0xFFFF7575);
  static const Color GREEN_COLOR = Color(0xFF009A59);
  static const Color RED_COLOR = Color(0xFFDC2E45);
  static const Color WHITE_COLOR = Color(0xffFFFFFF);
  static const Color SECONDARY_COLOR =
      Color(0xFF4CAF50); // Example secondary color
  static Color DARK_PRIMARY_COLOR =
      const Color(0xFF121212); // Example dark primary
  static Color DARK_SECONDARY_COLOR =
      const Color(0xFF1F1F1F); // Example dark secondary
  static Color DARK_BG_COLOR =
      const Color(0xFF181818); // Example dark background
  static const textColor = Color(0xFF292D32);
  static const Color SCAFFOLD_BLUE_BACKGROUND = Color(0xFF3B3B9E);
  static const Color TH_GREY_COLOR = Color.fromARGB(255, 138, 142, 150);

  // Colors for Manifest screen design
  static const Color MANIFEST_CARD_BG =
      Color(0xFF80CBC4); // Teal background color for manifest cards
  static const Color CANCELLED_COLOR =
      Color(0xFFE57373); // Red for cancelled orders
  static const Color COMPLETED_COLOR =
      Color(0xFF81C784); // Green for completed orders
  static const Color PENDING_COLOR =
      Color(0xFF64B5F6); // Blue for pending orders
  static const Color ACEPTED_COLOR =
      Color(0xFFFFF176); // Yellow for accepted orders
  static const Color CARD_SHADOW = Color(0x1A000000); // Shadow color for cards
  static const Color MANIFEST_DATE_BG =
      Color(0xFF4DB6AC); // Background for date header
  static const Color transparent =
      Colors.transparent; // Background for date header
}

class GetTheme extends GetxController {
  var isDark = true.obs;

  updateMode() {
    isDark.value = true;
    ThemeHelper().switchTheme();
    isDark.value = false;
    update();
  }
}

class ThemeHelper {
  final _box = GetStorage();

  ThemeMode get theme => _loadThemeFromBox() ? ThemeMode.dark : ThemeMode.light;

  bool _loadThemeFromBox() => _box.read('') ?? false;

  _saveThemeToBox(bool isDarkMode) => _box.write('', isDarkMode);

  void switchTheme() {
    Get.changeThemeMode(_loadThemeFromBox() ? ThemeMode.light : ThemeMode.dark);

    _saveThemeToBox(!_loadThemeFromBox());
  }
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.WHITE_COLOR,
    primaryColor: AppColors.PRIMARY_COLOR,
    primarySwatch: Colors.teal,
    brightness: Brightness.light,
    cardColor: AppColors.WHITE_COLOR,
    // textTheme: TTextTheme.lightTextTheme,
    appBarTheme: const AppBarTheme(),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(),
    elevatedButtonTheme:
        ElevatedButtonThemeData(style: ElevatedButton.styleFrom()),
  );
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.BLACK,
    primaryColor: AppColors.PRIMARY_COLOR_LIGHT,
    primarySwatch: Colors.teal,
    brightness: Brightness.dark,
    // textTheme: TTextTheme.darkTextTheme,
    appBarTheme: const AppBarTheme(),
    cardColor: const Color(0xff2f3e46),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(),
    elevatedButtonTheme:
        ElevatedButtonThemeData(style: ElevatedButton.styleFrom()),
  );
}

// class TTextTheme {
//   static TextTheme lightTextTheme = TextTheme(
//     headline1: TextStyle(
//         color: blackOnPrimary,
//         fontSize: 24,
//         fontFamily: Weights.londrinaRegular),
//     headline2: TextStyle(
//         color: blackOnPrimary,
//         fontSize: 22,
//         fontFamily: Weights.londrinaRegular),
//     headline3: TextStyle(
//         color: blackOnPrimary,
//         fontSize: 20,
//         fontFamily: Weights.londrinaRegular),
//     headline4: TextStyle(
//         color: blackOnPrimary, fontSize: 18, fontFamily: Weights.londrinaLight),
//     headline5: TextStyle(
//         color: blackOnPrimary, fontSize: 16, fontFamily: Weights.londrinaLight),
//     headline6: TextStyle(
//         color: blackOnPrimary, fontSize: 10, fontFamily: Weights.londrinaLight),
//
//     //subtitle2: GoogleFonts.poppins(color: Colors.deepPurple, fontSize: 24),
//   );
//   static TextTheme darkTextTheme = TextTheme(
//     headline1: TextStyle(
//         color: whiteOnPrimary,
//         fontSize: 24,
//         fontFamily: Weights.londrinaRegular),
//     headline2: TextStyle(
//         color: whiteOnPrimary,
//         fontSize: 22,
//         fontFamily: Weights.londrinaRegular),
//     headline3: TextStyle(
//         color: whiteOnPrimary,
//         fontSize: 20,
//         fontFamily: Weights.londrinaRegular),
//     headline4: TextStyle(
//         color: whiteOnPrimary, fontSize: 18, fontFamily: Weights.londrinaLight),
//     headline5: TextStyle(
//         color: whiteOnPrimary, fontSize: 16, fontFamily: Weights.londrinaLight),
//     headline6: TextStyle(
//         color: whiteOnPrimary, fontSize: 10, fontFamily: Weights.londrinaLight),
//   );
// }
