import '../entities/transaction.dart';
import '../repositories/finance_repository.dart';

class GetTransactionsUseCase {
  final FinanceRepository repository;

  GetTransactionsUseCase(this.repository);

  Future<List<Transaction>> call() => repository.getTransactions();
}
