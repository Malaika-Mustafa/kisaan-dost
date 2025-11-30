import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/providers/finance_controller.dart';
import '../../domain/entities/transaction.dart';

class TransactionFormWidget extends ConsumerStatefulWidget {
  const TransactionFormWidget({super.key});

  @override
  ConsumerState<TransactionFormWidget> createState() =>
      _TransactionFormWidgetState();
}

class _TransactionFormWidgetState extends ConsumerState<TransactionFormWidget> {
  final _formKey = GlobalKey<FormState>();
  String type = '', description = '', crop = '', category = '';
  double amount = 0;
  DateTime date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(financeControllerProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        title: Text(
          'نیا لین دین شامل کریں',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Directionality(
          textDirection: TextDirection.rtl, // Makes UI right-to-left for Urdu
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'قسم',
                    hintText: 'مثال: آمدنی یا خرچ',
                  ),
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.text,
                  onSaved: (val) => type = val ?? '',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'رقم',
                    hintText: 'رقم درج کریں',
                  ),
                  keyboardType: TextInputType.number,
                  onSaved: (val) => amount = double.tryParse(val ?? '') ?? 0,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'تفصیل',
                    hintText: 'مزید معلومات درج کریں',
                  ),
                  maxLines: 3,
                  onSaved: (val) => description = val ?? '',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'فصل',
                    hintText: 'متعلقہ فصل درج کریں',
                  ),
                  onSaved: (val) => crop = val ?? '',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'زمرہ',
                    hintText: 'زمرہ درج کریں',
                  ),
                  onSaved: (val) => category = val ?? '',
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  icon: const Icon(Icons.save),
                  label: const Text('محفوظ کریں'),
                  onPressed: () {
                    _formKey.currentState?.save();
                    final transaction = Transaction(
                      type: type,
                      amount: amount,
                      description: description,
                      crop: crop,
                      category: category,
                      date: date,
                    );
                    controller.addNewTransaction(transaction);
                    debugPrint('_______________________%%%%%%%%%%%%%%%%%%%%%');
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  icon: const Icon(Icons.cancel),
                  label: const Text('منسوخ کریں'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
