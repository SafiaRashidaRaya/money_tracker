import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../repositories/transaction_repository.dart';
import '../utils/format.dart';
import '../widgets/summary_card.dart';

class SummaryPage extends StatefulWidget {
  const SummaryPage({super.key});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  List<MoneyTransaction> _items = [];

  @override
  void initState() {
    super.initState();
    TransactionRepository().getAll().then((d) => setState(() => _items = d));
  }

  @override
  Widget build(BuildContext context) {
    final income = TransactionRepository.totalIncome(_items);
    final expense = TransactionRepository.totalExpense(_items);

    // Total per kategori
    final perCategory = <String, double>{};
    for (final t in _items) {
      final key = '${t.isIncome ? 'Pemasukan' : 'Pengeluaran'} - ${t.category}';
      perCategory[key] = (perCategory[key] ?? 0) + t.amount;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Keuangan'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SummaryCard(label: 'Total Pemasukan', amount: income, color: Colors.green, icon: Icons.arrow_upward),
          const SizedBox(height: 12),
          SummaryCard(label: 'Total Pengeluaran', amount: expense, color: Colors.red, icon: Icons.arrow_downward),
          const SizedBox(height: 12),
          SummaryCard(label: 'Saldo Akhir', amount: income - expense, color: Colors.blue, icon: Icons.account_balance_wallet),
          const SizedBox(height: 20),
          const Text('Ringkasan per Kategori',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...perCategory.entries.map((e) => Card(
                child: ListTile(title: Text(e.key), trailing: Text(rupiah(e.value))),
              )),
        ],
      ),
    );
  }
}
