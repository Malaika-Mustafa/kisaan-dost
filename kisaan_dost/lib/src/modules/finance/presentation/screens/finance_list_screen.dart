import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisaan_dost/src/core/theme/app_colors.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/providers/finance_controller.dart';

import '../widgets/transaction_item_widget.dart';
import '../widgets/transaction_form_widget.dart';

class FinanceListScreen extends ConsumerWidget {
  const FinanceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(financeControllerProvider);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        elevation: 0.5,
        centerTitle: true,
        title: Text(
          'مالی لین دین',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      // --- Urdu FAB ---
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.secondaryGreen,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'نیا لین دین شامل کریں',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TransactionFormWidget()),
        ),
      ),

      // --- Main Body ---
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: controller.loading
              ? const Center(child: CircularProgressIndicator())
              : controller.transactions.isEmpty
              ? const Center(
                  child: Text(
                    'کوئی لین دین موجود نہیں ہے',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: controller.transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = controller.transactions[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TransactionItemWidget(transaction: transaction),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
