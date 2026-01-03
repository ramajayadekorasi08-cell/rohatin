# MockAPI Resources - ESTO EBUH (2 Resources Only)

Panduan setup MockAPI dengan **hanya 2 resources** untuk mempermudah konfigurasi.

**Perubahan:** Data users akan di-hardcode di aplikasi, jadi hanya perlu setup `menu` dan `transactions` di MockAPI.

---

## 🍽️ Resource 1: menu

### Setup di MockAPI

1. Login ke [mockapi.io](https://mockapi.io)
2. Buat project baru: **"ESTO EBUH"**
3. Klik **"New Resource"** atau **"+"**
4. Nama resource: `menu`
5. Klik **"Create"**

### Field Schema

Tambahkan fields berikut dengan tipe data yang sesuai:

| Field Name | Type    | Wajib Diisi |
|------------|---------|-------------|
| id         | id      | Auto-generated |
| nama_menu  | string  | ✅ |
| harga      | number  | ✅ |
| kategori   | string  | ✅ |
| aktif      | boolean | ✅ (default: true) |

### Cara Input Data

Untuk setiap menu, klik tombol **"+"** atau **"Add"** lalu isi:

#### Menu 1 - Paket 1
```
nama_menu: Paket 1
harga: 10000
kategori: paket
aktif: true (centang checkbox)
```

#### Menu 2 - Paket 2
```
nama_menu: Paket 2
harga: 12000
kategori: paket
aktif: true
```

#### Menu 3 - Paket 3
```
nama_menu: Paket 3
harga: 15000
kategori: paket
aktif: true
```

#### Menu 4 - Paket 4
```
nama_menu: Paket 4
harga: 18000
kategori: paket
aktif: true
```

#### Menu 5 - Kerupuk
```
nama_menu: Kerupuk
harga: 1000
kategori: tambahan
aktif: true
```

#### Menu 6 - Es Teh Tambahan
```
nama_menu: Es Teh Tambahan
harga: 3000
kategori: tambahan
aktif: true
```

### JSON Format (untuk reference)
```json
[
  {
    "id": "1",
    "nama_menu": "Paket 1",
    "harga": 10000,
    "kategori": "paket",
    "aktif": true
  },
  {
    "id": "2",
    "nama_menu": "Paket 2",
    "harga": 12000,
    "kategori": "paket",
    "aktif": true
  },
  {
    "id": "3",
    "nama_menu": "Paket 3",
    "harga": 15000,
    "kategori": "paket",
    "aktif": true
  },
  {
    "id": "4",
    "nama_menu": "Paket 4",
    "harga": 18000,
    "kategori": "paket",
    "aktif": true
  },
  {
    "id": "5",
    "nama_menu": "Kerupuk",
    "harga": 1000,
    "kategori": "tambahan",
    "aktif": true
  },
  {
    "id": "6",
    "nama_menu": "Es Teh Tambahan",
    "harga": 3000,
    "kategori": "tambahan",
    "aktif": true
  }
]
```

---

## 🧾 Resource 2: transactions

### Setup di MockAPI

1. Klik **"New Resource"** atau **"+"**
2. Nama resource: `transactions`
3. Klik **"Create"**

### Field Schema

Tambahkan fields berikut:

| Field Name  | Type   | Wajib Diisi |
|-------------|--------|-------------|
| id          | id     | Auto-generated |
| tanggal     | string | ✅ (ISO 8601 format) |
| kasir       | string | ✅ |
| items       | object | ✅ (JSON array) |
| total_harga | number | ✅ |

### Cara Input Data

#### Transaction 1
```
tanggal: 2026-01-03T14:30:00+07:00
kasir: kasir
items: [{"nama":"Paket 1","qty":2,"harga":10000},{"nama":"Kerupuk","qty":3,"harga":1000}]
total_harga: 23000
```

**Cara input field `items`:**
1. Klik field items
2. Pilih tipe **"object"** atau pastikan bisa input JSON
3. Copy-paste JSON array di atas (tanpa tanda kutip luar)

#### Transaction 2
```
tanggal: 2026-01-03T15:45:00+07:00
kasir: kasir2
items: [{"nama":"Paket 2","qty":1,"harga":12000},{"nama":"Paket 3","qty":1,"harga":15000},{"nama":"Es Teh Tambahan","qty":2,"harga":3000}]
total_harga: 33000
```

#### Transaction 3
```
tanggal: 2026-01-03T16:20:00+07:00
kasir: kasir
items: [{"nama":"Paket 4","qty":3,"harga":18000},{"nama":"Kerupuk","qty":5,"harga":1000}]
total_harga: 59000
```

#### Transaction 4
```
tanggal: 2026-01-03T17:10:00+07:00
kasir: kasir2
items: [{"nama":"Paket 1","qty":1,"harga":10000},{"nama":"Paket 2","qty":1,"harga":12000}]
total_harga: 22000
```

#### Transaction 5
```
tanggal: 2026-01-03T18:00:00+07:00
kasir: kasir
items: [{"nama":"Paket 3","qty":2,"harga":15000},{"nama":"Es Teh Tambahan","qty":3,"harga":3000},{"nama":"Kerupuk","qty":4,"harga":1000}]
total_harga: 43000
```

### JSON Format (untuk reference)
```json
[
  {
    "id": "1",
    "tanggal": "2026-01-03T14:30:00+07:00",
    "kasir": "kasir",
    "items": [
      {"nama": "Paket 1", "qty": 2, "harga": 10000},
      {"nama": "Kerupuk", "qty": 3, "harga": 1000}
    ],
    "total_harga": 23000
  },
  {
    "id": "2",
    "tanggal": "2026-01-03T15:45:00+07:00",
    "kasir": "kasir2",
    "items": [
      {"nama": "Paket 2", "qty": 1, "harga": 12000},
      {"nama": "Paket 3", "qty": 1, "harga": 15000},
      {"nama": "Es Teh Tambahan", "qty": 2, "harga": 3000}
    ],
    "total_harga": 33000
  },
  {
    "id": "3",
    "tanggal": "2026-01-03T16:20:00+07:00",
    "kasir": "kasir",
    "items": [
      {"nama": "Paket 4", "qty": 3, "harga": 18000},
      {"nama": "Kerupuk", "qty": 5, "harga": 1000}
    ],
    "total_harga": 59000
  },
  {
    "id": "4",
    "tanggal": "2026-01-03T17:10:00+07:00",
    "kasir": "kasir2",
    "items": [
      {"nama": "Paket 1", "qty": 1, "harga": 10000},
      {"nama": "Paket 2", "qty": 1, "harga": 12000}
    ],
    "total_harga": 22000
  },
  {
    "id": "5",
    "tanggal": "2026-01-03T18:00:00+07:00",
    "kasir": "kasir",
    "items": [
      {"nama": "Paket 3", "qty": 2, "harga": 15000},
      {"nama": "Es Teh Tambahan", "qty": 3, "harga": 3000},
      {"nama": "Kerupuk", "qty": 4, "harga": 1000}
    ],
    "total_harga": 43000
  }
]
```

---

## 🔐 Login Credentials (Hardcoded di Aplikasi)

Data users **tidak perlu** dibuat di MockAPI. Sudah di-hardcode di aplikasi:

### Admin
- Username: `admin`
- Password: `admin123`
- Role: `admin`

### Kasir 1
- Username: `kasir`
- Password: `kasir123`
- Role: `kasir`

### Kasir 2
- Username: `kasir2`
- Password: `kasir123`
- Role: `kasir`

---

## 📝 Langkah-langkah Setup

### 1. Buat Project di MockAPI
- Buka [https://mockapi.io](https://mockapi.io)
- Login atau daftar (gratis)
- Klik **"New Project"**
- Nama: `ESTO EBUH`
- Klik **"Create"**

### 2. Setup Resource `menu`
- Klik **"New Resource"**
- Nama: `menu`
- Tambahkan 4 fields: `nama_menu`, `harga`, `kategori`, `aktif`
- Input 6 menu sesuai data di atas

### 3. Setup Resource `transactions`
- Klik **"New Resource"**
- Nama: `transactions`
- Tambahkan 4 fields: `tanggal`, `kasir`, `items`, `total_harga`
- Input 5 transaksi sesuai data di atas

### 4. Dapatkan URL API
Setelah setup, MockAPI akan memberikan URL seperti:
```
https://[project-id].mockapi.io
```

Contoh:
```
https://695929486c3282d9f1d6c46b.mockapi.io
```

### 5. Update Aplikasi Flutter
URL sudah dikonfigurasi di `lib/utils/constants.dart`:
```dart
static const String baseUrl = 'https://695929486c3282d9f1d6c46b.mockapi.io';
```

Jika URL berbeda, edit file tersebut.

---

## ✅ Checklist Setup

- [ ] Buat project "ESTO EBUH" di MockAPI
- [ ] Buat resource `menu` dengan 4 fields
- [ ] Input 6 menu (4 paket + 2 tambahan)
- [ ] Buat resource `transactions` dengan 4 fields
- [ ] Input 5 sample transaksi
- [ ] Copy URL project dari MockAPI
- [ ] Update `baseUrl` di `constants.dart` jika perlu
- [ ] Test endpoint di browser:
  - `https://[your-url].mockapi.io/menu`
  - `https://[your-url].mockapi.io/transactions`

---

## 🔗 Endpoint Summary

| Resource     | Endpoint | Method | Fungsi |
|--------------|----------|--------|--------|
| Menu         | `/menu` | GET    | Get all menus |
| Menu         | `/menu/:id` | GET | Get menu by ID |
| Menu         | `/menu` | POST   | Create menu |
| Menu         | `/menu/:id` | PUT | Update menu |
| Menu         | `/menu/:id` | DELETE | Delete menu |
| Transactions | `/transactions` | GET | Get all transactions |
| Transactions | `/transactions/:id` | GET | Get transaction by ID |
| Transactions | `/transactions` | POST | Create transaction |

---

## 💡 Tips Penting

### Untuk field `items` (JSON array):
Saat input transaksi, field `items` harus berupa JSON array yang valid:
```json
[{"nama":"Paket 1","qty":2,"harga":10000}]
```

**Jangan** gunakan format string:
```
"[{\"nama\":\"Paket 1\",\"qty\":2,\"harga\":10000}]"
```

### Untuk field `harga` dan `total_harga`:
Input sebagai **number** (tanpa tanda kutip):
```
10000
```

### Untuk field `aktif`:
Gunakan **boolean** (centang/uncheck checkbox):
```
true atau false
```

### Untuk field `tanggal`:
Gunakan format **ISO 8601** dengan timezone:
```
2026-01-03T14:30:00+07:00
```

---

## 🐛 Troubleshooting

### Error: "Cannot read property 'map'"
- Pastikan field `items` berupa JSON array, bukan string
- Cek format JSON valid (gunakan JSON validator online)

### Menu tidak muncul di aplikasi
- Pastikan ada data di resource `/menu`
- Cek field `aktif` bernilai `true`
- Verifikasi URL di `constants.dart` benar

### Login tidak berfungsi
- Login menggunakan data hardcoded, tidak perlu setup di MockAPI
- Gunakan kredensial yang sudah ditentukan (admin/admin123 atau kasir/kasir123)

### Data tidak tersimpan
- Cek koneksi internet
- Verifikasi endpoint di browser
- Lihat console Flutter untuk error message

---

## 🎯 Keuntungan 2 Resource

✅ **Lebih Sederhana**: Hanya perlu setup 2 resource  
✅ **Lebih Cepat**: Setup MockAPI lebih cepat  
✅ **Lebih Aman**: Password tidak disimpan di cloud  
✅ **Tetap Fungsional**: Semua fitur aplikasi tetap berjalan normal  

---

## 📞 Support

Jika ada masalah:
1. Cek dokumentasi MockAPI: [https://mockapi.io/docs](https://mockapi.io/docs)
2. Verifikasi tipe data setiap field
3. Test endpoint langsung di browser
4. Lihat console/debug log di Flutter

Selamat mencoba! 🚀
