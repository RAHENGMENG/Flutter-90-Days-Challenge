import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart'; // ទាញយក Screen ដែលយើងបានបង្កើត

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ra hengmeng',
      
      // FIX: Changed ( ) to { } here
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      home: const CalculatorScreen(),
    );
  }
}