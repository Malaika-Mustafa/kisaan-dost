import '../entities/transaction.dart';

abstract class FinanceRepository {
  Future<List<Transaction>> getTransactions();
  Future<void> addTransaction(Transaction transaction);
  Future<void> updateTransaction(int id, Transaction transaction);
  Future<void> deleteTransaction(int id);
}
