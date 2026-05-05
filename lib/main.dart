
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'loader_page.dart';
import 'package:provider/provider.dart';
import 'long_term_finance/long_term_models/survey_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => SurveyViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = GoogleFonts.quicksandTextTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: baseTextTheme.copyWith(
          headlineLarge: GoogleFonts.bebasNeue(
            textStyle: baseTextTheme.headlineLarge,
          ),
          headlineMedium: GoogleFonts.bebasNeue(
            textStyle: baseTextTheme.headlineMedium,
          ),
          headlineSmall: GoogleFonts.bebasNeue(
            textStyle: baseTextTheme.headlineSmall,
          ),
        ),
      ),
      home: const LoaderPage(),
    );
  }
}