import '../entities/transaction.dart';
import '../repositories/finance_repository.dart';

class UpdateTransactionUseCase {
  final FinanceRepository repository;

  UpdateTransactionUseCase(this.repository);

  Future<void> call(int id, Transaction transaction) async {
    await repository.updateTransaction(id, transaction);
  }
}
