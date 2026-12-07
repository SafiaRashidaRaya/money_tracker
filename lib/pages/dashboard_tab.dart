import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../repositories/transaction_repository.dart';
import '../utils/format.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

/// Halaman Beranda / Dashboard (Modul 2).
class DashboardTab extends StatefulWidget {
  final VoidCallback onSeeAll;
  const DashboardTab({super.key, required this.onSeeAll});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  final _repo = TransactionRepository();
  List<MoneyTransaction> _items = [];

  @override
  void initState() {
    super.initState();
    _repo.getAll().then((d) => setState(() => _items = d));
  }

  @override
  Widget build(BuildContext context) {
    final income = TransactionRepository.totalIncome(_items);
    final expense = TransactionRepository.totalExpense(_items);
    final balance = TransactionRepository.balance(_items);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        title: const Text('Money Tracker', style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Sapaan
          Container(
            color: Colors.blue,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Halo, Fajar! 👋',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                Text('Kelola keuanganmu dengan lebih baik',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kartu saldo
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1D4ED8), Color(0xFF3B82F6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Saldo Saat Ini', style: TextStyle(color: Colors.white70)),
                              const SizedBox(height: 4),
                              Text(rupiah(balance),
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const Icon(Icons.account_balance_wallet, color: Colors.amber, size: 48),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Ringkasan pemasukan & pengeluaran
                Row(
                  children: [
                    Expanded(
                        child: SummaryCard(
                            label: 'Pemasukan', amount: income, color: Colors.green, icon: Icons.arrow_upward)),
                    const SizedBox(width: 8),
                    Expanded(
                        child: SummaryCard(
                            label: 'Pengeluaran', amount: expense, color: Colors.red, icon: Icons.arrow_downward)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Transaksi Terbaru',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    TextButton(onPressed: widget.onSeeAll, child: const Text('Lihat Semua')),
                  ],
                ),
                if (_items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(child: Text('Belum ada transaksi')),
                  )
                else
                  ..._items.take(5).map((t) => TransactionTile(transaction: t)),
                const SizedBox(height: 70), // ruang agar tidak tertutup FAB
              ],
            ),
          ),
        ],
      ),
    );
  }
}
