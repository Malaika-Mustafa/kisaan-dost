import '../entities/transaction.dart';
import '../repositories/finance_repository.dart';

class AddTransactionUseCase {
  final FinanceRepository repository;

  AddTransactionUseCase(this.repository);

  Future<void> call(Transaction transaction) async {
    await repository.addTransaction(transaction);
  }
}
