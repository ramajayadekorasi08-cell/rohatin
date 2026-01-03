# Aplikasi Pemesanan Makanan ESTO EBUH

Aplikasi kasir berbasis Flutter untuk Warung Makan ESTO EBUH dengan backend MockAPI.

## 🎯 Fitur

### Admin
- ✅ Login sebagai admin
- ✅ CRUD Menu (Create, Read, Update, Delete)
- ✅ Lihat semua transaksi
- ✅ Lihat detail transaksi
- ✅ Laporan penjualan harian dengan filter tanggal

### Kasir
- ✅ Login sebagai kasir
- ✅ Lihat daftar menu aktif
- ✅ Input pesanan dengan quantity
- ✅ Perhitungan total otomatis
- ✅ Simpan transaksi ke MockAPI
- ✅ Tampilkan bukti pembayaran

## 📱 Struktur Aplikasi

```
lib/
├── main.dart                           # Entry point aplikasi
├── models/                             # Data models
│   ├── user.dart                       # Model User
│   ├── menu.dart                       # Model Menu
│   ├── order_item.dart                 # Model OrderItem
│   └── transaction.dart                # Model Transaction
├── services/
│   └── api_service.dart                # HTTP service untuk MockAPI
├── screens/
│   ├── login_screen.dart               # Login screen
│   ├── admin/
│   │   ├── admin_home_screen.dart      # Dashboard admin
│   │   ├── menu_management_screen.dart # CRUD menu
│   │   ├── transaction_list_screen.dart # List transaksi
│   │   ├── transaction_detail_screen.dart # Detail transaksi
│   │   └── daily_report_screen.dart    # Laporan harian
│   └── cashier/
│       ├── cashier_home_screen.dart    # Dashboard kasir
│       ├── order_screen.dart           # Input pesanan
│       └── receipt_screen.dart         # Bukti pembayaran
└── utils/
    ├── constants.dart                  # Konstanta & konfigurasi
    └── formatter.dart                  # Helper formatting
```

## 🚀 Setup & Instalasi

### 1. Prerequisites
- Flutter SDK (3.9.2 atau lebih baru)
- Dart SDK
- Android Studio / VS Code
- Akun MockAPI (gratis di [mockapi.io](https://mockapi.io))

### 2. Clone & Install Dependencies

```bash
cd uas_apk
flutter pub get
```

### 3. Setup MockAPI

**Hanya perlu 2 resources:**
- `menu` - Daftar menu makanan
- `transactions` - Data transaksi

**Users di-hardcode di aplikasi** (tidak perlu setup di MockAPI)

Ikuti panduan lengkap di file `MOCKAPI_RESOURCES.md` untuk:
- Membuat project di MockAPI
- Membuat 2 resources: menu, transactions
- Input sample data

URL MockAPI sudah dikonfigurasi di `lib/utils/constants.dart`:
```dart
static const String baseUrl = 'https://695929486c3282d9f1d6c46b.mockapi.io';
```

### 4. Jalankan Aplikasi

```bash
flutter run
```

## 🔐 Login Credentials

### Admin
- Username: `admin`
- Password: `admin123`

### Kasir
- Username: `kasir`
- Password: `kasir123`

## 📊 Alur Kerja Aplikasi

### Alur Admin:
1. Login dengan kredensial admin
2. Dashboard menampilkan 4 menu utama
3. **Kelola Menu**: CRUD menu paket dan tambahan
4. **Transaksi**: Lihat semua transaksi dan detailnya
5. **Laporan Harian**: Analisis penjualan per tanggal

### Alur Kasir:
1. Login dengan kredensial kasir
2. Klik "Buat Pesanan Baru"
3. Pilih menu dan atur quantity
4. Total dihitung otomatis
5. Klik "Proses Pesanan"
6. Bukti pembayaran ditampilkan
7. Transaksi tersimpan di MockAPI

## 🧮 Algoritma Perhitungan Total

```dart
int calculateTotal() {
  int total = 0;
  for (var menu in menus) {
    final qty = quantities[menu.id] ?? 0;
    total += qty * menu.harga;
  }
  return total;
}
```

## 🔧 Teknologi

- **Framework**: Flutter 3.9.2
- **Language**: Dart
- **HTTP Client**: package `http` ^1.1.0
- **Formatting**: package `intl` ^0.18.1
- **Backend**: MockAPI (REST API)
- **State Management**: setState (built-in)

## 📝 API Endpoints

### Menu
- `GET /menu` - Get all menus
- `GET /menu/:id` - Get menu by ID
- `POST /menu` - Create new menu
- `PUT /menu/:id` - Update menu
- `DELETE /menu/:id` - Delete menu

### Transactions
- `GET /transactions` - Get all transactions
- `GET /transactions/:id` - Get transaction by ID
- `POST /transactions` - Create new transaction

**Note:** Users di-hardcode di aplikasi (tidak ada endpoint users)

## 🎨 Fitur UI/UX

- Material Design
- Responsive layout
- Loading indicators
- Error handling dengan SnackBar
- Pull-to-refresh
- Form validation
- Konfirmasi dialog untuk delete
- Color-coded categories

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.1.0
  intl: ^0.18.1
```

## 🐛 Troubleshooting

### Aplikasi tidak bisa connect ke API
- Pastikan device/emulator terkoneksi internet
- Verifikasi URL MockAPI di `constants.dart`
- Test endpoint langsung di browser

### Login gagal
- Pastikan data user sudah ada di MockAPI
- Username dan password case-sensitive
- Cek response di console/debug

### Menu tidak muncul
- Pastikan ada data di resource `/menu`
- Cek field `aktif` bernilai `true`
- Refresh dengan pull-to-refresh

## 📄 License

Project ini dibuat untuk keperluan tugas kuliah/akhir.

## 👨‍💻 Developer

Aplikasi ESTO EBUH - Warung Makan
Powered by Flutter & MockAPI
