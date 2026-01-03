import 'package:flutter/material.dart';
import '../../models/menu.dart';
import '../../services/api_service.dart';
import '../../utils/constants.dart';
import '../../utils/formatter.dart';

class MenuManagementScreen extends StatefulWidget {
  const MenuManagementScreen({super.key});

  @override
  State<MenuManagementScreen> createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  final _apiService = ApiService();
  List<Menu> _menus = [];
  bool _isLoading = false;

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
        _menus = menus;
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

  Future<void> _showMenuDialog({Menu? menu}) async {
    final isEdit = menu != null;
    final nameController = TextEditingController(text: menu?.namaMenu ?? '');
    final priceController = TextEditingController(
      text: menu?.harga.toString() ?? '',
    );
    String selectedKategori = menu?.kategori ?? AppConstants.kategoriPaket;
    bool isActive = menu?.aktif ?? true;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Edit Menu' : 'Tambah Menu'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Menu',
                    hintText: 'Contoh: Paket 1',
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(
                    labelText: 'Harga',
                    hintText: 'Contoh: 10000',
                    prefixText: 'Rp ',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                DropdownButtonFormField<String>(
                  value: selectedKategori,
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'paket',
                      child: Text('Paket'),
                    ),
                    DropdownMenuItem(
                      value: 'tambahan',
                      child: Text('Tambahan'),
                    ),
                  ],
                  onChanged: (value) {
                    setDialogState(() {
                      selectedKategori = value!;
                    });
                  },
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                SwitchListTile(
                  title: const Text('Aktif'),
                  value: isActive,
                  onChanged: (value) {
                    setDialogState(() {
                      isActive = value;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final priceText = priceController.text.trim();

                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama menu tidak boleh kosong'),
                      backgroundColor: AppConstants.errorColor,
                    ),
                  );
                  return;
                }

                final price = int.tryParse(priceText);
                if (price == null || price <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Harga harus berupa angka positif'),
                      backgroundColor: AppConstants.errorColor,
                    ),
                  );
                  return;
                }

                Navigator.pop(context, {
                  'nama_menu': name,
                  'harga': price,
                  'kategori': selectedKategori,
                  'aktif': isActive,
                });
              },
              child: Text(isEdit ? 'Update' : 'Tambah'),
            ),
          ],
        ),
      ),
    );

    if (result != null) {
      if (isEdit) {
        await _updateMenu(menu!, result);
      } else {
        await _createMenu(result);
      }
    }
  }

  Future<void> _createMenu(Map<String, dynamic> data) async {
    final newMenu = Menu(
      id: '',
      namaMenu: data['nama_menu'],
      harga: data['harga'],
      kategori: data['kategori'],
      aktif: data['aktif'],
    );

    final created = await _apiService.createMenu(newMenu);
    if (created != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Menu berhasil ditambahkan'),
            backgroundColor: AppConstants.successColor,
          ),
        );
      }
      _loadMenus();
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal menambahkan menu'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _updateMenu(Menu menu, Map<String, dynamic> data) async {
    final updatedMenu = menu.copyWith(
      namaMenu: data['nama_menu'],
      harga: data['harga'],
      kategori: data['kategori'],
      aktif: data['aktif'],
    );

    final updated = await _apiService.updateMenu(menu.id, updatedMenu);
    if (updated != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Menu berhasil diupdate'),
            backgroundColor: AppConstants.successColor,
          ),
        );
      }
      _loadMenus();
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal mengupdate menu'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _deleteMenu(Menu menu) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus "${menu.namaMenu}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await _apiService.deleteMenu(menu.id);
      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Menu berhasil dihapus'),
              backgroundColor: AppConstants.successColor,
            ),
          );
        }
        _loadMenus();
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Gagal menghapus menu'),
              backgroundColor: AppConstants.errorColor,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Group menus by kategori
    final paketMenus = _menus.where((m) => m.isPaket).toList();
    final tambahanMenus = _menus.where((m) => m.isTambahan).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Menu'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadMenus,
              child: _menus.isEmpty
                  ? const Center(
                      child: Text('Belum ada menu'),
                    )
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
                      ],
                    ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMenuDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Menu'),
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
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingSmall),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: menu.aktif
              ? AppConstants.primaryColor
              : AppConstants.textSecondary,
          child: Icon(
            menu.isPaket ? Icons.restaurant : Icons.add_circle,
            color: Colors.white,
          ),
        ),
        title: Text(
          menu.namaMenu,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: menu.aktif ? null : TextDecoration.lineThrough,
          ),
        ),
        subtitle: Text(
          AppFormatter.formatCurrency(menu.harga),
          style: TextStyle(
            color: AppConstants.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!menu.aktif)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppConstants.textSecondary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Nonaktif',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                ),
              ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _showMenuDialog(menu: menu),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              color: AppConstants.errorColor,
              onPressed: () => _deleteMenu(menu),
            ),
          ],
        ),
      ),
    );
  }
}
