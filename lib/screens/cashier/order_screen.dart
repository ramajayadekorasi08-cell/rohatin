import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../models/menu.dart';
import '../../models/order_item.dart';
import '../../models/transaction.dart';
import '../../services/api_service.dart';
import '../../utils/constants.dart';
import '../../utils/formatter.dart';
import 'receipt_screen.dart';

class OrderScreen extends StatefulWidget {
  final User user;

  const OrderScreen({super.key, required this.user});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _apiService = ApiService();
  List<Menu> _menus = [];
  final Map<String, int> _quantities = {}; // menuId -> quantity
  bool _isLoading = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadMenus();
  }

  Future<void> _loadMenus() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final menus = await _apiService.getMenus();
      setState(() {
        // Filter hanya menu yang aktif
        _menus = menus.where((menu) => menu.aktif).toList();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading menus: $e'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _updateQuantity(String menuId, int change) {
    setState(() {
      final currentQty = _quantities[menuId] ?? 0;
      final newQty = currentQty + change;
      
      if (newQty <= 0) {
        _quantities.remove(menuId);
      } else {
        _quantities[menuId] = newQty;
      }
    });
  }

  int _calculateTotal() {
    int total = 0;
    for (var menu in _menus) {
      final qty = _quantities[menu.id] ?? 0;
      total += qty * menu.harga;
    }
    return total;
  }

  List<OrderItem> _buildOrderItems() {
    final items = <OrderItem>[];
    for (var menu in _menus) {
      final qty = _quantities[menu.id] ?? 0;
      if (qty > 0) {
        items.add(OrderItem(
          nama: menu.namaMenu,
          qty: qty,
          harga: menu.harga,
        ));
      }
    }
    return items;
  }

  Future<void> _saveTransaction() async {
    final orderItems = _buildOrderItems();
    
    if (orderItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih minimal 1 menu'),
          backgroundColor: AppConstants.warningColor,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final transaction = Transaction(
        id: '',
        tanggal: DateTime.now(),
        kasir: widget.user.username,
        items: orderItems,
        totalHarga: _calculateTotal(),
      );

      final saved = await _apiService.createTransaction(transaction);
      
      if (saved != null && mounted) {
        // Navigate ke receipt screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ReceiptScreen(
              transaction: saved,
              user: widget.user,
            ),
          ),
        );
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Gagal menyimpan transaksi'),
              backgroundColor: AppConstants.errorColor,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final paketMenus = _menus.where((m) => m.isPaket).toList();
    final tambahanMenus = _menus.where((m) => m.isTambahan).toList();
    final total = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Pesanan'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Menu List
                Expanded(
                  child: _menus.isEmpty
                      ? const Center(child: Text('Tidak ada menu tersedia'))
                      : ListView(
                          padding: const EdgeInsets.all(AppConstants.paddingMedium),
                          children: [
                            if (paketMenus.isNotEmpty) ...[
                              _buildSectionHeader('Paket'),
                              ...paketMenus.map((menu) => _buildMenuCard(menu)),
                              const SizedBox(height: AppConstants.paddingMedium),
                            ],
                            if (tambahanMenus.isNotEmpty) ...[
                              _buildSectionHeader('Tambahan'),
                              ...tambahanMenus.map((menu) => _buildMenuCard(menu)),
                            ],
                            const SizedBox(height: 100), // Space for bottom bar
                          ],
                        ),
                ),

                // Bottom Total Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'TOTAL',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              AppFormatter.formatCurrency(total),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppConstants.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.paddingMedium),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isSaving ? null : _saveTransaction,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppConstants.secondaryColor,
                              padding: const EdgeInsets.symmetric(
                                vertical: AppConstants.paddingMedium,
                              ),
                            ),
                            child: _isSaving
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : const Text(
                                    'PROSES PESANAN',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppConstants.paddingSmall,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildMenuCard(Menu menu) {
    final qty = _quantities[menu.id] ?? 0;

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Row(
          children: [
            // Menu Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.namaMenu,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppFormatter.formatCurrency(menu.harga),
                    style: TextStyle(
                      fontSize: 14,
                      color: AppConstants.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Quantity Controls
            if (qty == 0)
              ElevatedButton(
                onPressed: () => _updateQuantity(menu.id, 1),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.secondaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Tambah'),
              )
            else
              Row(
                children: [
                  IconButton(
                    onPressed: () => _updateQuantity(menu.id, -1),
                    icon: const Icon(Icons.remove_circle),
                    color: AppConstants.errorColor,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      qty.toString(),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _updateQuantity(menu.id, 1),
                    icon: const Icon(Icons.add_circle),
                    color: AppConstants.secondaryColor,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
