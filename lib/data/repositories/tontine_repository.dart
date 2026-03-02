import 'package:sqflite/sqflite.dart';

import '../database/local_database.dart';
import '../models/member.dart';
import '../models/transaction_entry.dart';

class DashboardStats {
  const DashboardStats({
    required this.totalCotisations,
    required this.totalEntrees,
    required this.totalSorties,
    required this.balance,
  });

  final double totalCotisations;
  final double totalEntrees;
  final double totalSorties;
  final double balance;
}

class TontineRepository {
  Database? _db;

  Future<void> init() async {
    _db = await LocalDatabase.instance.database;
  }

  Database get db {
    final database = _db;
    if (database == null) {
      throw StateError('Repository not initialized');
    }
    return database;
  }

  Future<List<Member>> getMembers() async {
    final maps = await db.query('members', orderBy: 'created_at DESC');
    return maps.map(Member.fromMap).toList();
  }

  Future<void> addMember(Member member) async {
    await db.insert('members', member.toMap());
  }

  Future<List<TransactionEntry>> getTransactions() async {
    final maps = await db.query('transactions', orderBy: 'date DESC');
    return maps.map((map) {
      final normalized = Map<String, Object?>.from(map);
      normalized['amount'] = (map['amount'] as num).toDouble();
      return TransactionEntry.fromMap(normalized);
    }).toList();
  }

  Future<void> addTransaction(TransactionEntry entry) async {
    await db.insert('transactions', entry.toMap());
  }

  Future<DashboardStats> calculateStats() async {
    final rows = await db.rawQuery(
      'SELECT type, COALESCE(SUM(amount), 0) as total FROM transactions GROUP BY type',
    );

    double cotisations = 0;
    double entrees = 0;
    double sorties = 0;

    for (final row in rows) {
      final total = (row['total'] as num).toDouble();
      switch (row['type']) {
        case 'cotisation':
          cotisations = total;
          break;
        case 'entree':
          entrees = total;
          break;
        case 'sortie':
          sorties = total;
          break;
      }
    }

    return DashboardStats(
      totalCotisations: cotisations,
      totalEntrees: entrees,
      totalSorties: sorties,
      balance: cotisations + entrees - sorties,
    );
  }
}
