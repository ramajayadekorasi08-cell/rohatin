import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/menu.dart';
import '../models/transaction.dart';
import '../utils/constants.dart';

class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Headers untuk HTTP request
  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  // ==================== USER / AUTHENTICATION ====================

  /// Login user dengan username dan password
  /// Returns User jika berhasil, null jika gagal
  Future<User?> login(String username, String password) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final List<dynamic> users = json.decode(response.body);
        
        // Cari user dengan username dan password yang cocok
        for (var userData in users) {
          final user = User.fromJson(userData);
          if (user.username == username && user.password == password) {
            return user;
          }
        }
        
        // User tidak ditemukan
        return null;
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      print('Error during login: $e');
      return null;
    }
  }

  /// Get semua users
  Future<List<User>> getUsers() async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting users: $e');
      return [];
    }
  }

  // ==================== MENU ====================

  /// Get semua menu
  Future<List<Menu>> getMenus() async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.menuEndpoint}');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Menu.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load menus: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting menus: $e');
      return [];
    }
  }

  /// Get menu berdasarkan ID
  Future<Menu?> getMenuById(String id) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.menuEndpoint}/$id');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        return Menu.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load menu: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting menu by id: $e');
      return null;
    }
  }

  /// Create menu baru
  Future<Menu?> createMenu(Menu menu) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.menuEndpoint}');
      
      // Buat body tanpa id (MockAPI akan generate otomatis)
      final body = {
        'nama_menu': menu.namaMenu,
        'harga': menu.harga,
        'kategori': menu.kategori,
        'aktif': menu.aktif,
      };

      final response = await http.post(
        url,
        headers: _headers,
        body: json.encode(body),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Menu.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create menu: ${response.statusCode}');
      }
    } catch (e) {
      print('Error creating menu: $e');
      return null;
    }
  }

  /// Update menu
  Future<Menu?> updateMenu(String id, Menu menu) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.menuEndpoint}/$id');
      
      final body = {
        'nama_menu': menu.namaMenu,
        'harga': menu.harga,
        'kategori': menu.kategori,
        'aktif': menu.aktif,
      };

      final response = await http.put(
        url,
        headers: _headers,
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        return Menu.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update menu: ${response.statusCode}');
      }
    } catch (e) {
      print('Error updating menu: $e');
      return null;
    }
  }

  /// Delete menu
  Future<bool> deleteMenu(String id) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.menuEndpoint}/$id');
      final response = await http.delete(url, headers: _headers);

      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else {
        throw Exception('Failed to delete menu: ${response.statusCode}');
      }
    } catch (e) {
      print('Error deleting menu: $e');
      return false;
    }
  }

  // ==================== TRANSACTIONS ====================

  /// Get semua transaksi
  Future<List<Transaction>> getTransactions() async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.transactionsEndpoint}');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load transactions: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting transactions: $e');
      return [];
    }
  }

  /// Get transaksi berdasarkan ID
  Future<Transaction?> getTransactionById(String id) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.transactionsEndpoint}/$id');
      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        return Transaction.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load transaction: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting transaction by id: $e');
      return null;
    }
  }

  /// Create transaksi baru
  Future<Transaction?> createTransaction(Transaction transaction) async {
    try {
      final url = Uri.parse('${AppConstants.baseUrl}${AppConstants.transactionsEndpoint}');
      
      // Buat body tanpa id (MockAPI akan generate otomatis)
      final body = {
        'tanggal': transaction.tanggal.toIso8601String(),
        'kasir': transaction.kasir,
        'items': transaction.items.map((item) => item.toJson()).toList(),
        'total_harga': transaction.totalHarga,
      };

      final response = await http.post(
        url,
        headers: _headers,
        body: json.encode(body),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Transaction.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create transaction: ${response.statusCode}');
      }
    } catch (e) {
      print('Error creating transaction: $e');
      return null;
    }
  }

  /// Get transaksi hari ini
  Future<List<Transaction>> getTodayTransactions() async {
    try {
      final allTransactions = await getTransactions();
      final today = DateTime.now();
      
      return allTransactions.where((transaction) {
        return transaction.tanggal.year == today.year &&
               transaction.tanggal.month == today.month &&
               transaction.tanggal.day == today.day;
      }).toList();
    } catch (e) {
      print('Error getting today transactions: $e');
      return [];
    }
  }
}
