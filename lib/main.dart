import 'package:flutter/material.dart';

import 'screens/accueil_screen.dart';

void main() => runApp(const MyAccountApp());

class MyAccountApp extends StatelessWidget {
  const MyAccountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyAccount',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const AccueilScreen(),
    );
  }
}