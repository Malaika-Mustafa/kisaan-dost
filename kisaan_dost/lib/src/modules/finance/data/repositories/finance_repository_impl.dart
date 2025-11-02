import 'package:kisaan_dost/src/modules/finance/data/dtos/finance_remote_data_source.dart';
import 'package:kisaan_dost/src/modules/finance/data/models/transaction_model.dart';
import 'package:kisaan_dost/src/modules/finance/domain/entities/transaction.dart';
import 'package:kisaan_dost/src/modules/finance/domain/repositories/finance_repository.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  final FinanceRemoteDataSource remoteDataSource;

  FinanceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Transaction>> getTransactions() async {
    final models = await remoteDataSource.getTransactions();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addTransaction(Transaction transaction) {
    final model = TransactionModel.fromEntity(transaction);
    return remoteDataSource.addTransaction(model);
  }

  @override
  Future<void> updateTransaction(int id, Transaction transaction) {
    final model = TransactionModel.fromEntity(transaction);
    return remoteDataSource.updateTransaction(id, model);
  }

  @override
  Future<void> deleteTransaction(int id) {
    return remoteDataSource.deleteTransaction(id);
  }
}
