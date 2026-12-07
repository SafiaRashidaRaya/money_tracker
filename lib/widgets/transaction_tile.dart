import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/format.dart';

/// Dialog konfirmasi hapus (FR-05).
Future<bool> confirmDelete(BuildContext context) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Hapus Transaksi?'),
      content: const Text('Yakin ingin menghapus transaksi ini?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Hapus'),
        ),
      ],
    ),
  );
  return res ?? false;
}

class TransactionTile extends StatelessWidget {
  final MoneyTransaction transaction;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const TransactionTile({super.key, required this.transaction, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final color = t.isIncome ? Colors.green : Colors.red;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      elevation: 0,
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.12),
          child: Icon(categoryIcon(t.category), color: color),
        ),
        title: Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${tanggalRelatif(t.date)} • ${t.category}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${t.isIncome ? '+' : '-'} ${rupiah(t.amount)}',
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            if (onEdit != null || onDelete != null)
              PopupMenuButton<String>(
                onSelected: (v) => v == 'edit' ? onEdit?.call() : onDelete?.call(),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Hapus')),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
