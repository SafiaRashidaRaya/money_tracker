import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const menus = [
      (Icons.label_outline, 'Kategori Transaksi'),
      (Icons.settings_outlined, 'Pengaturan'),
      (Icons.cloud_outlined, 'Backup & Ekspor'),
      (Icons.info_outline, 'Tentang Aplikasi'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: CircleAvatar(radius: 28, child: Icon(Icons.person, size: 32)),
              title: Text('Fajar B.', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('fajar@kampus.ac.id'),
            ),
          ),
          const SizedBox(height: 8),
          ...menus.map((m) => Card(
                child: ListTile(
                  leading: Icon(m.$1),
                  title: Text(m.$2),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              )),
        ],
      ),
    );
  }
}
