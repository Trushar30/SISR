import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets.dart';
import 'screens/home.dart';

void main() {
  runApp(const SISRApp());
}

class SISRApp extends StatelessWidget {
  const SISRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SISR App',
      theme: ThemeData(
        scaffoldBackgroundColor: bgColor,
        primaryColor: primaryColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: surfaceColor,
          elevation: 0,
          iconTheme: IconThemeData(color: textColor),
          titleTextStyle: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        textTheme: GoogleFonts.outfitTextTheme().apply(bodyColor: textColor, displayColor: textColor),
      ),
      home: const Home(),
    );
  }
}
