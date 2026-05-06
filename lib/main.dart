import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'provider.dart';
import 'widgets.dart';
import 'screens/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('sisr_box');

  runApp(
    ChangeNotifierProvider(
      create: (_) => InventoryProvider(),
      child: const SISRApp(),
    ),
  );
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
