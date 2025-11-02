import '../repositories/finance_repository.dart';

class DeleteTransactionUseCase {
  final FinanceRepository repository;

  DeleteTransactionUseCase(this.repository);

  Future<void> call(int id) async {
    await repository.deleteTransaction(id);
  }
}
