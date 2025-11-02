import 'package:flutter/material.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/providers/finance_controller.dart';
import '../../domain/entities/transaction.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../screens/transaction_screen.dart';

class TransactionItemWidget extends ConsumerWidget {
  final Transaction transaction;
  const TransactionItemWidget({required this.transaction});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(financeControllerProvider);

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        title: Text('${transaction.type} - ${transaction.amount}'),
        subtitle: Text('${transaction.description} | ${transaction.crop}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.green),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      EditTransactionScreen(transaction: transaction),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => controller.removeTransaction(transaction.id!),
            ),
          ],
        ),
      ),
    );
  }
}
