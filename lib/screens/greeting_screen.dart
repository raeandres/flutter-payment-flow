import 'package:flutter/material.dart';
import '../services/payment_service.dart';
import 'submit_screen.dart';

class GreetingScreen extends StatelessWidget {
  const GreetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Flow')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Inter-Bank Payment',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Ready to make a payment?'),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                final success = await PaymentService.precapture();
                if (success && context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubmitScreen()),
                  );
                }
              },
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
