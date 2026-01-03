import 'order_item.dart';

class Transaction {
  final String id;
  final DateTime tanggal;
  final String kasir;
  final List<OrderItem> items;
  final int totalHarga;

  Transaction({
    required this.id,
    required this.tanggal,
    required this.kasir,
    required this.items,
    required this.totalHarga,
  });

  // Factory constructor untuk membuat Transaction dari JSON
  factory Transaction.fromJson(Map<String, dynamic> json) {
    // Parse items array
    List<OrderItem> itemsList = [];
    if (json['items'] != null && json['items'] is List) {
      itemsList = (json['items'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList();
    }

    return Transaction(
      id: json['id'].toString(),
      tanggal: _parseDateTime(json['tanggal']),
      kasir: json['kasir'] ?? '',
      items: itemsList,
      totalHarga: _parseInt(json['total_harga']),
    );
  }

  // Helper method untuk parse DateTime
  static DateTime _parseDateTime(dynamic value) {
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return DateTime.now();
      }
    }
    return DateTime.now();
  }

  // Helper method untuk parse integer
  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  // Method untuk convert Transaction ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tanggal': tanggal.toIso8601String(),
      'kasir': kasir,
      'items': items.map((item) => item.toJson()).toList(),
      'total_harga': totalHarga,
    };
  }

  // Method untuk menghitung total dari items
  static int calculateTotal(List<OrderItem> items) {
    return items.fold(0, (sum, item) => sum + item.subtotal);
  }

  // Method untuk cek apakah transaksi di hari tertentu
  bool isOnDate(DateTime date) {
    return tanggal.year == date.year &&
        tanggal.month == date.month &&
        tanggal.day == date.day;
  }

  // Method untuk cek apakah transaksi hari ini
  bool get isToday {
    final now = DateTime.now();
    return isOnDate(now);
  }
}
