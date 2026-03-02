import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../data/models/transaction_entry.dart';
import '../../shared/widgets/section_card.dart';
import '../members/add_member_sheet.dart';
import '../transactions/add_transaction_sheet.dart';
import 'dashboard_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'fr_FR', symbol: 'FCFA ');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tontine Pro'),
        actions: [
          IconButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => const AddMemberSheet(),
            ),
            icon: const Icon(Icons.group_add_rounded),
          ),
          IconButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => const AddTransactionSheet(),
            ),
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
      body: Consumer<DashboardController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: controller.loadData,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionCard(
                  title: 'Vue globale',
                  child: Wrap(
                    runSpacing: 8,
                    children: [
                      _MetricTile(
                        label: 'Solde',
                        value: currency.format(controller.stats.balance),
                        color: Colors.teal,
                      ),
                      _MetricTile(
                        label: 'Cotisations',
                        value: currency.format(
                          controller.stats.totalCotisations,
                        ),
                        color: Colors.blue,
                      ),
                      _MetricTile(
                        label: 'Entrées',
                        value: currency.format(controller.stats.totalEntrees),
                        color: Colors.green,
                      ),
                      _MetricTile(
                        label: 'Sorties',
                        value: currency.format(controller.stats.totalSorties),
                        color: Colors.red,
                      ),
                    ],
                  ),
                ),
                SectionCard(
                  title: 'Membres (${controller.members.length})',
                  child: controller.members.isEmpty
                      ? const Text('Aucun membre pour le moment.')
                      : Column(
                          children: controller.members
                              .map(
                                (member) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(member.fullName),
                                  subtitle: Text(member.phone),
                                ),
                              )
                              .toList(),
                        ),
                ),
                SectionCard(
                  title: 'Dernières opérations',
                  child: controller.transactions.isEmpty
                      ? const Text('Aucune opération enregistrée.')
                      : Column(
                          children: controller.transactions
                              .take(8)
                              .map(
                                (entry) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    backgroundColor: _colorForType(entry.type)
                                        .withOpacity(0.15),
                                    child: Icon(
                                      _iconForType(entry.type),
                                      color: _colorForType(entry.type),
                                    ),
                                  ),
                                  title: Text(entry.note),
                                  subtitle: Text(
                                    DateFormat(
                                      'dd/MM/yyyy HH:mm',
                                    ).format(entry.date),
                                  ),
                                  trailing: Text(
                                    currency.format(entry.amount),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: _colorForType(entry.type),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Color _colorForType(TransactionType type) {
    switch (type) {
      case TransactionType.cotisation:
        return Colors.blue;
      case TransactionType.sortie:
        return Colors.red;
      case TransactionType.entree:
        return Colors.green;
    }
  }

  static IconData _iconForType(TransactionType type) {
    switch (type) {
      case TransactionType.cotisation:
        return Icons.savings_outlined;
      case TransactionType.sortie:
        return Icons.arrow_upward_rounded;
      case TransactionType.entree:
        return Icons.arrow_downward_rounded;
    }
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
