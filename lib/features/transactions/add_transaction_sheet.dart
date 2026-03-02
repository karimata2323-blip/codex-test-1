import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/transaction_entry.dart';
import '../dashboard/dashboard_controller.dart';

class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  TransactionType _selectedType = TransactionType.cotisation;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + viewInsets.bottom),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nouvelle opération',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TransactionType>(
              value: _selectedType,
              decoration: const InputDecoration(labelText: 'Type'),
              items: const [
                DropdownMenuItem(
                  value: TransactionType.cotisation,
                  child: Text('Cotisation'),
                ),
                DropdownMenuItem(
                  value: TransactionType.entree,
                  child: Text('Entrée (don, apport)'),
                ),
                DropdownMenuItem(
                  value: TransactionType.sortie,
                  child: Text('Sortie (dépense, retrait)'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedType = value);
                }
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Montant'),
              validator: (value) {
                final parsed = double.tryParse(value ?? '');
                if (parsed == null || parsed <= 0) {
                  return 'Entrez un montant valide';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _noteController,
              decoration: const InputDecoration(labelText: 'Note'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'La note est obligatoire'
                  : null,
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _save,
              child: const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    await context.read<DashboardController>().addTransaction(
          type: _selectedType,
          amount: double.parse(_amountController.text),
          note: _noteController.text.trim(),
        );

    if (mounted) Navigator.of(context).pop();
  }
}
