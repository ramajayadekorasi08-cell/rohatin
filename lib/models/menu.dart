class Menu {
  final String id;
  final String namaMenu;
  final int harga;
  final String kategori; // "paket" atau "tambahan"
  final bool aktif;

  Menu({
    required this.id,
    required this.namaMenu,
    required this.harga,
    required this.kategori,
    this.aktif = true,
  });

  // Factory constructor untuk membuat Menu dari JSON
  factory Menu.fromJson(Map<String, dynamic> json) {
    return Menu(
      id: json['id'].toString(),
      namaMenu: json['nama_menu'] ?? '',
      harga: _parseHarga(json['harga']),
      kategori: json['kategori'] ?? 'paket',
      aktif: json['aktif'] ?? true,
    );
  }

  // Helper method untuk parse harga (bisa string atau int dari API)
  static int _parseHarga(dynamic harga) {
    if (harga is int) return harga;
    if (harga is double) return harga.toInt();
    if (harga is String) return int.tryParse(harga) ?? 0;
    return 0;
  }

  // Method untuk convert Menu ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_menu': namaMenu,
      'harga': harga,
      'kategori': kategori,
      'aktif': aktif,
    };
  }

  // Method untuk membuat copy Menu dengan perubahan tertentu
  Menu copyWith({
    String? id,
    String? namaMenu,
    int? harga,
    String? kategori,
    bool? aktif,
  }) {
    return Menu(
      id: id ?? this.id,
      namaMenu: namaMenu ?? this.namaMenu,
      harga: harga ?? this.harga,
      kategori: kategori ?? this.kategori,
      aktif: aktif ?? this.aktif,
    );
  }

  // Method untuk cek apakah menu adalah paket
  bool get isPaket => kategori.toLowerCase() == 'paket';

  // Method untuk cek apakah menu adalah tambahan
  bool get isTambahan => kategori.toLowerCase() == 'tambahan';
}
