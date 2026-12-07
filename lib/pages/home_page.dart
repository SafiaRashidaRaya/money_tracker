import 'package:flutter/material.dart';
import 'add_transaction_page.dart';
import 'dashboard_tab.dart';
import 'profile_page.dart';
import 'summary_page.dart';
import 'transaction_list_page.dart';

/// Kerangka utama: halaman aktif + Bottom Navigation + FAB tengah.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0; // 0 Beranda, 1 Analitik, 2 Transaksi, 3 Profil
  int _tick = 0; // dinaikkan agar halaman memuat ulang data

  Future<void> _addTransaction() async {
    await Navigator.push(
        context, MaterialPageRoute(builder: (_) => const AddTransactionPage()));
    setState(() => _tick++);
  }

  Widget _page() {
    final key = ValueKey('$_index-$_tick');
    switch (_index) {
      case 1:
        return SummaryPage(key: key);
      case 2:
        return TransactionListPage(key: key);
      case 3:
        return ProfilePage(key: key);
      default:
        return DashboardTab(key: key, onSeeAll: () => setState(() => _index = 2));
    }
  }

  Widget _navItem(IconData icon, String label, int i) {
    final selected = _index == i;
    final color = selected ? Colors.blue : Colors.grey;
    return InkWell(
      onTap: () => setState(() => _index = i),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            Text(label, style: TextStyle(color: color, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _page(),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTransaction,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home, 'Beranda', 0),
            _navItem(Icons.bar_chart, 'Analitik', 1),
            const SizedBox(width: 48),
            _navItem(Icons.list, 'Transaksi', 2),
            _navItem(Icons.person, 'Profil', 3),
          ],
        ),
      ),
    );
  }
}
