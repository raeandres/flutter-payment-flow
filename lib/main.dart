import 'package:flutter/material.dart';
import 'screens/greeting_screen.dart';

void main() {
  runApp(const PaymentApp());
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payment Flow',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GreetingScreen(),
    );
  }
}
