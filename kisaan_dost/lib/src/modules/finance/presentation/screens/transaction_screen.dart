import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/providers/finance_controller.dart';
import '../../domain/entities/transaction.dart';

class EditTransactionScreen extends ConsumerStatefulWidget {
  final Transaction transaction;

  const EditTransactionScreen({super.key, required this.transaction});

  @override
  ConsumerState<EditTransactionScreen> createState() =>
      _EditTransactionScreenState();
}

class _EditTransactionScreenState extends ConsumerState<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late String type, description, crop, category;
  late double amount;

  @override
  void initState() {
    super.initState();
    type = widget.transaction.type;
    description = widget.transaction.description;
    crop = widget.transaction.crop;
    category = widget.transaction.category;
    amount = widget.transaction.amount;
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(financeControllerProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: const Text(
          'لین دین میں ترمیم کریں',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: size.height * 0.02,
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                // Transaction Type
                TextFormField(
                  initialValue: type,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'قسم (آمدن / خرچ)',
                    prefixIcon: const Icon(Icons.swap_horiz),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  onSaved: (val) => type = val ?? '',
                ),
                const SizedBox(height: 16),

                // Amount
                TextFormField(
                  initialValue: amount.toString(),
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'رقم',
                    prefixIcon: const Icon(Icons.currency_rupee),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  onSaved: (val) => amount = double.tryParse(val ?? '') ?? 0,
                ),
                const SizedBox(height: 16),

                // Description
                TextFormField(
                  initialValue: description,
                  maxLines: 3,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'تفصیل',
                    prefixIcon: const Icon(Icons.description_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.text,
                  onSaved: (val) => description = val ?? '',
                ),
                const SizedBox(height: 16),

                // Crop
                TextFormField(
                  initialValue: crop,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'فصل',
                    prefixIcon: const Icon(Icons.grass),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.text,
                  onSaved: (val) => crop = val ?? '',
                ),
                const SizedBox(height: 16),

                // Category
                TextFormField(
                  initialValue: category,
                  textAlign: TextAlign.right,
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    labelText: 'زمرہ',
                    prefixIcon: const Icon(Icons.category_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.text,
                  onSaved: (val) => category = val ?? '',
                ),
                const SizedBox(height: 24),

                // Update Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0061FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      'اپ ڈیٹ کریں',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    onPressed: () {
                      _formKey.currentState?.save();
                      final updatedTransaction = Transaction(
                        id: widget.transaction.id,
                        type: type,
                        amount: amount,
                        description: description,
                        crop: crop,
                        category: category,
                        date: widget.transaction.date,
                      );
                      controller.updateExistingTransaction(
                        widget.transaction.id!,
                        updatedTransaction,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
