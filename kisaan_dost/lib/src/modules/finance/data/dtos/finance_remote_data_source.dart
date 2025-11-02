import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/core/services/network_service/routes/api_routes.dart';
import '../models/transaction_model.dart';

class FinanceRemoteDataSource {
  final String baseUrl = ApiRoutes.financeBaseUrl;

  Future<List<TransactionModel>> getTransactions() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes)) as List;
        return data.map((e) => TransactionModel.fromJson(e)).toList();
      } else {
        debugPrint('Failed to fetch transactions: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      debugPrint('Error fetching transactions: $e');
      return [];
    }
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(transaction.toJson()),
    );
    if (response.statusCode != 200)
      throw Exception('Failed to add transaction');
  }

  Future<void> updateTransaction(int id, TransactionModel transaction) async {
    final response = await http.put(
      Uri.parse('$baseUrl$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(transaction.toJson()),
    );
    if (response.statusCode != 200)
      throw Exception('Failed to update transaction');
  }

  Future<void> deleteTransaction(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl$id'));
    if (response.statusCode != 200)
      throw Exception('Failed to delete transaction');
  }
}
