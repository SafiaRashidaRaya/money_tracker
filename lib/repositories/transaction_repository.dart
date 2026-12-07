import '../database/database_helper.dart';
import '../models/transaction.dart';

/// Penghubung antara UI dan database (CRUD).
class TransactionRepository {
  final _helper = DatabaseHelper.instance;

  Future<int> insert(MoneyTransaction t) async {
    final db = await _helper.database;
    return db.insert('transactions', t.toMap()..remove('id'));
  }

  Future<List<MoneyTransaction>> getAll() async {
    final db = await _helper.database;
    final rows = await db.query('transactions', orderBy: 'date DESC, id DESC');
    return rows.map(MoneyTransaction.fromMap).toList();
  }

  Future<int> update(MoneyTransaction t) async {
    final db = await _helper.database;
    return db.update('transactions', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
  }

  Future<int> delete(int id) async {
    final db = await _helper.database;
    return db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  // ---- Perhitungan ringkasan (FR-06) ----
  static double totalIncome(List<MoneyTransaction> l) =>
      l.where((t) => t.isIncome).fold(0.0, (s, t) => s + t.amount);

  static double totalExpense(List<MoneyTransaction> l) =>
      l.where((t) => !t.isIncome).fold(0.0, (s, t) => s + t.amount);

  static double balance(List<MoneyTransaction> l) => totalIncome(l) - totalExpense(l);
}
