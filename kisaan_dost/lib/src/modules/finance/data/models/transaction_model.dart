import 'package:kisaan_dost/src/modules/finance/domain/entities/transaction.dart';

class TransactionModel {
  final int? id;
  final String type;
  final double amount;
  final String description;
  final String crop;
  final String category;
  final DateTime date;

  TransactionModel({
    this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.crop,
    required this.category,
    required this.date,
  });

  // Convert from JSON
  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      TransactionModel(
        id: json['id'],
        type: json['type'],
        amount: (json['amount'] as num).toDouble(),
        description: json['description'],
        crop: json['crop'],
        category: json['category'],
        date: DateTime.parse(json['date']),
      );

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'amount': amount,
    'description': description,
    'crop': crop,
    'category': category,
    'date': date.toIso8601String(),
  };

  // Convert from Domain Entity
  factory TransactionModel.fromEntity(Transaction entity) => TransactionModel(
    id: entity.id,
    type: entity.type,
    amount: entity.amount,
    description: entity.description,
    crop: entity.crop,
    category: entity.category,
    date: entity.date,
  );

  // Convert back to Domain Entity
  Transaction toEntity() => Transaction(
    id: id,
    type: type,
    amount: amount,
    description: description,
    crop: crop,
    category: category,
    date: date,
  );
}
