import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String rupiah(double v) => 'Rp ${NumberFormat.decimalPattern('id').format(v)}';
String tanggal(DateTime d) => DateFormat('dd MMM yyyy').format(d);

/// "Hari ini", "Kemarin", atau tanggal biasa.
String tanggalRelatif(DateTime d) {
  final n = DateTime.now();
  final diff = DateTime(n.year, n.month, n.day)
      .difference(DateTime(d.year, d.month, d.day))
      .inDays;
  if (diff == 0) return 'Hari ini';
  if (diff == 1) return 'Kemarin';
  return tanggal(d);
}

IconData categoryIcon(String c) {
  switch (c) {
    case 'Belanja':
      return Icons.shopping_cart;
    case 'Makan':
      return Icons.restaurant;
    case 'Transport':
      return Icons.directions_bus;
    case 'Hiburan':
      return Icons.movie;
    case 'Gaji':
      return Icons.payments;
    case 'Uang Saku':
      return Icons.account_balance_wallet;
    case 'Freelance':
      return Icons.work;
    default:
      return Icons.category;
  }
}

const incomeCategories = ['Gaji', 'Uang Saku', 'Freelance', 'Lainnya'];
const expenseCategories = ['Belanja', 'Makan', 'Transport', 'Hiburan', 'Lainnya'];
