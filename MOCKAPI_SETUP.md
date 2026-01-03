# Setup MockAPI untuk ESTO EBUH

## 1. Buat Project di MockAPI

1. Buka [https://mockapi.io](https://mockapi.io)
2. Login atau buat akun baru
3. Buat project baru dengan nama "ESTO EBUH"

## 2. Buat Resources

### Resource 1: users

**Endpoint:** `/users`

**Schema:**
```json
{
  "id": "string",
  "username": "string",
  "password": "string",
  "role": "string"
}
```

**Sample Data:**

```json
[
  {
    "id": "1",
    "username": "admin",
    "password": "admin123",
    "role": "admin"
  },
  {
    "id": "2",
    "username": "kasir",
    "password": "kasir123",
    "role": "kasir"
  },
  {
    "id": "3",
    "username": "kasir2",
    "password": "kasir123",
    "role": "kasir"
  }
]
```

---

### Resource 2: menu

**Endpoint:** `/menu`

**Schema:**
```json
{
  "id": "string",
  "nama_menu": "string",
  "harga": "number",
  "kategori": "string",
  "aktif": "boolean"
}
```

**Sample Data:**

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

### Resource 3: transactions

**Endpoint:** `/transactions`

**Schema:**
```json
{
  "id": "string",
  "tanggal": "string (ISO 8601)",
  "kasir": "string",
  "items": "array",
  "total_harga": "number"
}
```

**Sample Data:**

```json
[
  {
    "id": "1",
    "tanggal": "2026-01-03T14:30:00+07:00",
    "kasir": "kasir",
    "items": [
      {
        "nama": "Paket 1",
        "qty": 2,
        "harga": 10000
      },
      {
        "nama": "Kerupuk",
        "qty": 3,
        "harga": 1000
      }
    ],
    "total_harga": 23000
  },
  {
    "id": "2",
    "tanggal": "2026-01-03T15:45:00+07:00",
    "kasir": "kasir2",
    "items": [
      {
        "nama": "Paket 2",
        "qty": 1,
        "harga": 12000
      },
      {
        "nama": "Paket 3",
        "qty": 1,
        "harga": 15000
      },
      {
        "nama": "Es Teh Tambahan",
        "qty": 2,
        "harga": 3000
      }
    ],
    "total_harga": 33000
  }
]
```

---

## 3. Cara Input Data di MockAPI

### Untuk setiap resource:

1. Klik nama resource (users, menu, atau transactions)
2. Klik tombol **"+ New"** atau **"Add"**
3. Isi field sesuai schema:
   - **users**: username, password, role
   - **menu**: nama_menu, harga, kategori, aktif
   - **transactions**: tanggal, kasir, items (dalam format JSON array), total_harga
4. Klik **"Save"**

### Tips untuk field `items` di transactions:

Saat menambahkan transaksi, untuk field `items`, masukkan JSON array seperti ini:

```json
[
  {"nama": "Paket 1", "qty": 2, "harga": 10000},
  {"nama": "Kerupuk", "qty": 1, "harga": 1000}
]
```

---

## 4. Verifikasi Setup

Setelah semua data diinput, test endpoint dengan browser atau Postman:

- **GET Users:** `https://695929486c3282d9f1d6c46b.mockapi.io/users`
- **GET Menu:** `https://695929486c3282d9f1d6c46b.mockapi.io/menu`
- **GET Transactions:** `https://695929486c3282d9f1d6c46b.mockapi.io/transactions`

Pastikan semua endpoint mengembalikan data dengan benar.

---

## 5. Update Aplikasi Flutter (Sudah Dikonfigurasi)

URL MockAPI sudah dikonfigurasi di file:
`lib/utils/constants.dart`

```dart
static const String baseUrl = 'https://695929486c3282d9f1d6c46b.mockapi.io';
```

Jika URL berubah, edit file tersebut.

---

## Troubleshooting

### Error 404 Not Found
- Pastikan resource sudah dibuat di MockAPI
- Cek ejaan endpoint (users, menu, transactions)

### Data tidak muncul di aplikasi
- Cek koneksi internet
- Verifikasi URL di constants.dart
- Test endpoint langsung di browser

### Login gagal
- Pastikan ada data user di resource `/users`
- Username dan password harus exact match (case-sensitive)
