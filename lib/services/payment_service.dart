import '../models/account.dart';

class PaymentService {
  static const String baseUrl = 'https://api.example.com';

  static Future<bool> precapture() async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  static Future<bool> submit(Account from, Account to, double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return from.balance >= amount;
  }

  static Future<bool> confirm(Transaction transaction) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  static Future<String> authorize(Transaction transaction) async {
    await Future.delayed(const Duration(seconds: 1));
    return 'TXN${DateTime.now().millisecondsSinceEpoch}';
  }

  static List<Account> getMockAccounts() {
    return [
      Account(id: '1', name: 'Savings Account', balance: 5000.0),
      Account(id: '2', name: 'Checking Account', balance: 2500.0),
      Account(id: '3', name: 'Business Account', balance: 10000.0),
    ];
  }
}
