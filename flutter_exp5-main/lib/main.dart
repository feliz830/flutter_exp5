import 'package:flutter/material.dart';
import 'input_screen.dart';
import 'result_screen.dart';

void main() {
  runApp(BudgetApp());
}

class BudgetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget App',
      initialRoute: '/',
      routes: {
        '/': (context) => InputScreen(),
        '/result': (context) => ResultScreen(),
      },
    );
  }
}
