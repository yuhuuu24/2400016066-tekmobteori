import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const ReminderApp());
}

class ReminderApp extends StatelessWidget {
  const ReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Reminder Tugas',

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor:
            const Color(0xffF7F3EF),

        colorScheme:
            ColorScheme.fromSeed(
          seedColor:
              const Color(0xff8D6E63),
        ),

        appBarTheme:
            const AppBarTheme(
          backgroundColor:
              Color(0xff6D4C41),

          foregroundColor:
              Colors.white,

          centerTitle: true,
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor:
              Color(0xff8D6E63),

          foregroundColor:
              Colors.white,
        ),
      ),

      home: const HomePage(),
    );
  }
}