import 'package:flutter/material.dart';

import '../services/build_result_card_Theme.dart';

final Color appAccent = const Color(0xFF0B6EFD);      // your blue
final Color lightBg = const Color(0xFFFFFFFF);
final Color darkBg  = const Color(0xFF0B1220);

// Slightly greyish text colors (not pure black)
final Color primaryTextLight = const Color(0xFF1F2937);  // heading / prominent
final Color secondaryTextLight = const Color(0xFF4B5563); // body / subdued

final Color primaryTextDark = const Color(0xFFE6EEF6);
final Color secondaryTextDark = const Color(0xFFB9C6D9);

ThemeData buildLightTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: appAccent, brightness: Brightness.light),
    scaffoldBackgroundColor: lightBg,


    // Global text theme (fonts + greyish colors)
    textTheme: TextTheme(

      displayLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryTextLight),
      titleLarge:   TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: primaryTextLight),
      titleMedium:  TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: primaryTextLight),
      bodyLarge:    TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: secondaryTextLight),
      bodyMedium:   TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: secondaryTextLight),
      bodySmall: TextStyle(fontSize: 13,fontWeight: FontWeight.w200,color: secondaryTextLight),
      labelLarge:   TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: primaryTextLight),
    ).apply(displayColor: primaryTextLight, bodyColor: secondaryTextLight),

    // Make all ElevatedButtons black by default
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(TextStyle(fontWeight: FontWeight.w600,color:primaryTextLight,fontSize: 12 )),
        backgroundColor: WidgetStateProperty.all(Color(0xFF0B6EFD)),
        foregroundColor: WidgetStateProperty.all(Color(0xffffffff)),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
        padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 7, horizontal: 10)),
      ),
    ),


    // ListTile / Drawer styling: hover & selected colors
    listTileTheme: ListTileThemeData(
      iconColor: primaryTextDark,
      textColor: primaryTextLight,
      selectedColor: appAccent,
      // color when hovering
      selectedTileColor: appAccent.withValues(alpha: 0.12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),


    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return TextStyle(color:appAccent, fontWeight: FontWeight.w600);
        return TextStyle(color: secondaryTextLight);
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return IconThemeData(color: appAccent);
        return IconThemeData(color: secondaryTextLight);
      }),
      backgroundColor: Colors.transparent,
    ),

      extensions: <ThemeExtension<dynamic>>[BuildResultCardTheme(
          normal: TextStyle(fontSize: 14,color: secondaryTextLight),
          highlight: TextStyle(fontSize:14,color: appAccent,fontWeight: FontWeight.bold)),
],

    //Card and surfaces subtle elevation
    // cardTheme: CardThemeData(
    //   elevation: 0,
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    //   color: Colors.white,
    // ),
    iconTheme: const IconThemeData(color: Color(0xFF0B6EFD)),
    cardTheme: const CardThemeData(color: Color(0xFFFFFFFF)),



    // AppBar default style
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: primaryTextLight,
      centerTitle: false,
      iconTheme: IconThemeData(color: primaryTextLight),
    ),
  );
}

ThemeData buildDarkTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(seedColor: appAccent, brightness: Brightness.dark),
    scaffoldBackgroundColor: darkBg,

    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryTextDark),
      titleLarge:   TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: primaryTextDark),
      titleMedium:  TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: primaryTextDark),
      bodyLarge:    TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: secondaryTextDark),
      bodyMedium:   TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: secondaryTextDark),
      bodySmall: TextStyle(fontSize: 13,fontWeight: FontWeight.w200,color: secondaryTextDark),
      labelLarge:   TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: primaryTextDark),
    ).apply(displayColor: primaryTextDark, bodyColor: secondaryTextDark),

    iconTheme: const IconThemeData(color: Color(0xFFFFFFFF)),
    cardTheme: const CardThemeData(color: Color(0x541C1C1C)),


      extensions: <ThemeExtension<dynamic>>[BuildResultCardTheme(
          normal: TextStyle(fontSize: 14,color: secondaryTextDark),
          highlight: TextStyle(fontSize:14,color: appAccent,fontWeight: FontWeight.bold)),
      ],

    // Keep ElevatedButton black in dark theme as well (or change to white if preferred)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(TextStyle(fontSize: 12,color: primaryTextDark,fontWeight: FontWeight.w600)),
        backgroundColor: WidgetStateProperty.all(Color(0xFF0B6EFD)),
        foregroundColor: WidgetStateProperty.all(Colors.white),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
        padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 7, horizontal: 10)),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(Colors.white)
      )
    ),

    listTileTheme: ListTileThemeData(
      iconColor: primaryTextDark,
      textColor: primaryTextDark,
      selectedColor: appAccent,

      selectedTileColor: appAccent.withValues(alpha: 0.12),
    ),

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: darkBg,
      foregroundColor: primaryTextDark,
      iconTheme: IconThemeData(color: primaryTextDark),
    ),


    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return TextStyle(color:lightBg, fontWeight: FontWeight.w600);
        return TextStyle(color: secondaryTextLight);
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return IconThemeData(color: lightBg);
        return IconThemeData(color: secondaryTextLight);
      }),
      backgroundColor: Colors.transparent,
    ),







  );
}
