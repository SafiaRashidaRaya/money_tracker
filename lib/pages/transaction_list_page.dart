import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../repositories/transaction_repository.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_page.dart';

class TransactionListPage extends StatefulWidget {
  const TransactionListPage({super.key});

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {
  final _repo = TransactionRepository();
  List<MoneyTransaction> _items = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _repo.getAll();
    setState(() => _items = data);
  }

  Future<void> _edit(MoneyTransaction t) async {
    await Navigator.push(
        context, MaterialPageRoute(builder: (_) => AddTransactionPage(transaction: t)));
    _load();
  }

  Future<void> _delete(MoneyTransaction t) async {
    if (await confirmDelete(context)) {
      await _repo.delete(t.id!);
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Transaksi'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _items.isEmpty
          ? const Center(child: Text('Belum ada transaksi'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _items.length,
              itemBuilder: (context, i) {
                final t = _items[i];
                return TransactionTile(
                  transaction: t,
                  onEdit: () => _edit(t),
                  onDelete: () => _delete(t),
                );
              },
            ),
    );
  }
}
