import 'package:flutter/material.dart';
import '../models/account.dart';
import '../services/payment_service.dart';
import 'confirm_screen.dart';

class SubmitScreen extends StatefulWidget {
  const SubmitScreen({super.key});

  @override
  State<SubmitScreen> createState() => _SubmitScreenState();
}

class _SubmitScreenState extends State<SubmitScreen> {
  final _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Account? _fromAccount;
  Account? _toAccount;
  final List<Account> _accounts = PaymentService.getMockAccounts();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<Account>(
                decoration: const InputDecoration(labelText: 'From Account'),
                value: _fromAccount,
                items: _accounts.map((account) {
                  return DropdownMenuItem(
                    value: account,
                    child: Text('${account.name} - \$${account.balance}'),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _fromAccount = value),
                validator: (value) => value == null ? 'Select from account' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Account>(
                decoration: const InputDecoration(labelText: 'To Account'),
                value: _toAccount,
                items: _accounts.map((account) {
                  return DropdownMenuItem(
                    value: account,
                    child: Text('${account.name} - \$${account.balance}'),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _toAccount = value),
                validator: (value) => value == null ? 'Select to account' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter amount';
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) return 'Invalid amount';
                  if (_fromAccount != null && amount > _fromAccount!.balance) {
                    return 'Insufficient funds';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final amount = double.parse(_amountController.text);
                    final success = await PaymentService.submit(_fromAccount!, _toAccount!, amount);
                    if (success && context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConfirmScreen(
                            fromAccount: _fromAccount!,
                            toAccount: _toAccount!,
                            amount: amount,
                          ),
                        ),
                      );
                    }
                  }
                },
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
