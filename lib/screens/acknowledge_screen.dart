import 'package:flutter/material.dart';
import '../models/account.dart';
import '../services/payment_service.dart';
import '../services/notification_service.dart';

class AcknowledgeScreen extends StatefulWidget {
  final Transaction transaction;

  const AcknowledgeScreen({super.key, required this.transaction});

  @override
  State<AcknowledgeScreen> createState() => _AcknowledgeScreenState();
}

class _AcknowledgeScreenState extends State<AcknowledgeScreen> {
  String? transactionId;

  @override
  void initState() {
    super.initState();
    _processTransaction();
  }

  _processTransaction() async {
    final id = await PaymentService.authorize(widget.transaction);
    setState(() => transactionId = id);
    NotificationService.showSuccessNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Complete')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 20),
            const Text(
              'Payment Successful!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Transaction ID: ${transactionId ?? 'Processing...'}'),
                    const SizedBox(height: 8),
                    Text('Amount: \$${widget.transaction.amount.toStringAsFixed(2)}'),
                    const SizedBox(height: 8),
                    Text('From: ${widget.transaction.fromAccount.name}'),
                    const SizedBox(height: 8),
                    Text('To: ${widget.transaction.toAccount.name}'),
                    const SizedBox(height: 8),
                    Text('Time: ${widget.transaction.timestamp.toString().substring(0, 19)}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Your payment has been submitted successfully and the amount has been delivered to the recipient.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}
