// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Color small_text_color =
    const Color.fromARGB(255, 146, 146, 146); //for grey colour
const TextStyle edit_profile_heading_style = TextStyle(
    fontSize: 18,
    color: Color.fromARGB(
        255, 146, 146, 146)); //used for labels in editing profile page
TextStyle small_text_style = const TextStyle(
    fontSize: 13,
    color: Color.fromARGB(255, 146, 146, 146)); //for small text structure

ThemeData lightTheme = ThemeData(
    // elevatedButtonTheme: ElevatedButtonThemeData(
    //     style: ButtonStyle(backgroundColor: Material)),
    // buttonTheme: ButtonThemeData(highlightColor: ),
    brightness: Brightness.light,
    hintColor: const Color.fromARGB(255, 69, 69, 69),
    iconTheme: const IconThemeData(color: Colors.black),
    appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromARGB(255, 255, 128, 57),
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(color: Colors.black, fontSize: 20)),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      headlineSmall: const TextStyle(fontSize: 30),
      bodySmall: const TextStyle(color: Colors.black, fontSize: 20),
      bodyMedium: const TextStyle(color: Colors.black),
      labelLarge: const TextStyle(
          color: Colors.black, fontSize: 18, fontWeight: FontWeight.normal),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
        foregroundColor: Colors.white,
        backgroundColor: Color.fromARGB(255, 101, 49, 20)),
    dividerColor: const Color.fromARGB(255, 178, 178, 178),
    scaffoldBackgroundColor: const Color.fromARGB(255, 251, 248, 254),
    colorScheme: const ColorScheme.light(
      background: Colors.black,
      primary: Color.fromARGB(255, 101, 49, 20), //in buttons
      secondary: Color.fromARGB(255, 255, 202, 101), //in links
      tertiary: Colors.black,
      primaryContainer:
          Color.fromRGBO(212, 210, 255, 0.848), //used in navigation bar
      onPrimary: Colors.black, //for text value (texttheme) in textfields
    ),
    cardColor: Color.fromARGB(255, 255, 224, 178)
    //in buttons
    // secondary: Color.fromARGB(255, 255, 128, 57), //in links), //in buttons

    // secondary: Color.fromARGB(255, 255, 128, 57), //in links
    );

ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    floatingActionButtonTheme:
        const FloatingActionButtonThemeData(foregroundColor: Colors.black),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 21, 21, 21),
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    hintColor: const Color.fromARGB(255, 232, 232, 232),
    scaffoldBackgroundColor: const Color.fromARGB(255, 21, 21, 21),
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      headlineSmall: const TextStyle(fontSize: 30),
      bodySmall: const TextStyle(
          color: Color.fromARGB(255, 232, 232, 232), fontSize: 20),
      labelLarge: const TextStyle(
          color: Color.fromARGB(255, 232, 232, 232), fontSize: 18),
      bodyMedium: const TextStyle(color: Color.fromARGB(255, 232, 232, 232)),
    ),
    colorScheme: const ColorScheme.dark(
      background: Colors.black,
      primary: Color.fromARGB(255, 255, 128, 57),
      secondary: Color.fromRGBO(155, 149, 255, 1),
      tertiary: Colors.white,
      primaryContainer: Color.fromRGBO(130, 124, 253, 0.418),
      onPrimary: Color.fromARGB(255, 194, 194, 194),
    ));
