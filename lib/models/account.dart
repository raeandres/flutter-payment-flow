class Account {
  final String id;
  final String name;
  final double balance;

  Account({required this.id, required this.name, required this.balance});
}

class Transaction {
  final String id;
  final Account fromAccount;
  final Account toAccount;
  final double amount;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.fromAccount,
    required this.toAccount,
    required this.amount,
    required this.timestamp,
  });
}
