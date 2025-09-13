import 'package:flutter/material.dart';
import '../models/account.dart';
import '../services/payment_service.dart';
import 'acknowledge_screen.dart';

class ConfirmScreen extends StatelessWidget {
  final Account fromAccount;
  final Account toAccount;
  final double amount;

  const ConfirmScreen({
    super.key,
    required this.fromAccount,
    required this.toAccount,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final timestamp = DateTime.now();
    
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Amount: \$${amount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text('From: ${fromAccount.name} (\$${fromAccount.balance.toStringAsFixed(2)})'),
                    const SizedBox(height: 8),
                    Text('To: ${toAccount.name} (\$${toAccount.balance.toStringAsFixed(2)})'),
                    const SizedBox(height: 8),
                    Text('Time: ${timestamp.toString().substring(0, 19)}'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            const Text('Swipe to confirm payment', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            GestureDetector(
              onHorizontalDragEnd: (details) async {
                if (details.primaryVelocity! > 0) {
                  final transaction = Transaction(
                    id: 'temp',
                    fromAccount: fromAccount,
                    toAccount: toAccount,
                    amount: amount,
                    timestamp: timestamp,
                  );
                  
                  final success = await PaymentService.confirm(transaction);
                  if (success && context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AcknowledgeScreen(
                          transaction: transaction,
                        ),
                      ),
                    );
                  }
                }
              },
              child: Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_forward, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Swipe to Confirm', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
