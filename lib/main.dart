import 'package:flutter/material.dart';
import 'package:calculadora/screens/calculator_screens.dart';

void main() {
  runApp( const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
     // debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1C1C1E),
        primaryColor: Colors.orangeAccent,
        colorScheme: const ColorScheme.dark().copyWith(
          secondary: Colors.orangeAccent,
        )
      ),
     // home: const CalculatorScreen();
    );
  }
}