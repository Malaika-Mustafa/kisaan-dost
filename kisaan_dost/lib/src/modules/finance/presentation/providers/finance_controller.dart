import 'package:flutter/material.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:kisaan_dost/src/modules/finance/data/dtos/finance_remote_data_source.dart';
import 'package:kisaan_dost/src/modules/finance/data/repositories/finance_repository_impl.dart';
import 'package:kisaan_dost/src/modules/finance/domain/usecases/add_transaction_usecase.dart';
import 'package:kisaan_dost/src/modules/finance/domain/usecases/delete_transaction_usecase.dart';
import 'package:kisaan_dost/src/modules/finance/domain/usecases/update_transaction_usecase.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/usecases/get_transactions_usecase.dart';

class FinanceController with ChangeNotifier {
  final GetTransactionsUseCase getTransactionsUseCase;
  final AddTransactionUseCase addTransactionUseCase;
  final UpdateTransactionUseCase updateTransactionUseCase;
  final DeleteTransactionUseCase deleteTransactionUseCase;

  List<Transaction> transactions = [];
  bool loading = false;

  FinanceController({
    required this.getTransactionsUseCase,
    required this.addTransactionUseCase,
    required this.updateTransactionUseCase,
    required this.deleteTransactionUseCase,
  }) {
    fetchTransactions();
  }

  Future<void> fetchTransactions() async {
    loading = true;
    notifyListeners();
    transactions = await getTransactionsUseCase();
    loading = false;
    notifyListeners();
  }

  Future<void> addNewTransaction(Transaction transaction) async {
    await addTransactionUseCase(transaction);
    await fetchTransactions();
  }

  Future<void> updateExistingTransaction(
    int id,
    Transaction transaction,
  ) async {
    await updateTransactionUseCase(id, transaction);
    await fetchTransactions();
  }

  Future<void> removeTransaction(int id) async {
    await deleteTransactionUseCase(id);
    await fetchTransactions();
  }
}

final financeControllerProvider = ChangeNotifierProvider<FinanceController>((
  ref,
) {
  final remote = FinanceRemoteDataSource();
  final repo = FinanceRepositoryImpl(remoteDataSource: remote);
  return FinanceController(
    getTransactionsUseCase: GetTransactionsUseCase(repo),
    addTransactionUseCase: AddTransactionUseCase(repo),
    updateTransactionUseCase: UpdateTransactionUseCase(repo),
    deleteTransactionUseCase: DeleteTransactionUseCase(repo),
  );
});
