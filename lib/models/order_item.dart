class OrderItem {
  final String nama;
  final int qty;
  final int harga;

  OrderItem({
    required this.nama,
    required this.qty,
    required this.harga,
  });

  // Factory constructor untuk membuat OrderItem dari JSON
  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      nama: json['nama'] ?? '',
      qty: _parseInt(json['qty']),
      harga: _parseInt(json['harga']),
    );
  }

  // Helper method untuk parse integer
  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  // Method untuk convert OrderItem ke JSON
  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'qty': qty,
      'harga': harga,
    };
  }

  // Method untuk menghitung subtotal
  int get subtotal => qty * harga;

  // Method untuk membuat copy dengan perubahan
  OrderItem copyWith({
    String? nama,
    int? qty,
    int? harga,
  }) {
    return OrderItem(
      nama: nama ?? this.nama,
      qty: qty ?? this.qty,
      harga: harga ?? this.harga,
    );
  }
}
