class Transaction {
  final int? id;
  final String type;
  final double amount;
  final String description;
  final String crop;
  final String category;
  final DateTime date;

  Transaction({
    this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.crop,
    required this.category,
    required this.date,
  });
}
