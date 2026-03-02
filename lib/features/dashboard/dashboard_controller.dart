import 'package:flutter/foundation.dart';

import '../../data/models/member.dart';
import '../../data/models/transaction_entry.dart';
import '../../data/repositories/tontine_repository.dart';

class DashboardController extends ChangeNotifier {
  DashboardController(this._repository);

  final TontineRepository _repository;

  List<Member> members = const [];
  List<TransactionEntry> transactions = const [];
  DashboardStats stats = const DashboardStats(
    totalCotisations: 0,
    totalEntrees: 0,
    totalSorties: 0,
    balance: 0,
  );
  bool isLoading = false;

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();

    members = await _repository.getMembers();
    transactions = await _repository.getTransactions();
    stats = await _repository.calculateStats();

    isLoading = false;
    notifyListeners();
  }

  Future<void> addMember({required String name, required String phone}) async {
    await _repository.addMember(
      Member(fullName: name, phone: phone, createdAt: DateTime.now()),
    );
    await loadData();
  }

  Future<void> addTransaction({
    required TransactionType type,
    required double amount,
    required String note,
    int? memberId,
  }) async {
    await _repository.addTransaction(
      TransactionEntry(
        type: type,
        memberId: memberId,
        amount: amount,
        note: note,
        date: DateTime.now(),
      ),
    );
    await loadData();
  }
}
