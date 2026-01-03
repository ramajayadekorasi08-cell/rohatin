import 'package:flutter/material.dart';
import '../../models/transaction.dart';
import '../../services/api_service.dart';
import '../../utils/constants.dart';
import '../../utils/formatter.dart';

class DailyReportScreen extends StatefulWidget {
  const DailyReportScreen({super.key});

  @override
  State<DailyReportScreen> createState() => _DailyReportScreenState();
}

class _DailyReportScreenState extends State<DailyReportScreen> {
  final _apiService = ApiService();
  List<Transaction> _todayTransactions = [];
  bool _isLoading = false;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadDailyReport();
  }

  Future<void> _loadDailyReport() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final allTransactions = await _apiService.getTransactions();
      
      // Filter transaksi berdasarkan tanggal yang dipilih
      final filteredTransactions = allTransactions.where((transaction) {
        return transaction.tanggal.year == _selectedDate.year &&
               transaction.tanggal.month == _selectedDate.month &&
               transaction.tanggal.day == _selectedDate.day;
      }).toList();

      setState(() {
        _todayTransactions = filteredTransactions;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading report: $e'),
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

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _loadDailyReport();
    }
  }

  Map<String, int> _calculateMenuSales() {
    final menuSales = <String, int>{};
    
    for (var transaction in _todayTransactions) {
      for (var item in transaction.items) {
        menuSales[item.nama] = (menuSales[item.nama] ?? 0) + item.qty;
      }
    }
    
    return menuSales;
  }

  int _calculateTotalRevenue() {
    return _todayTransactions.fold(
      0,
      (sum, transaction) => sum + transaction.totalHarga,
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuSales = _calculateMenuSales();
    final totalRevenue = _calculateTotalRevenue();
    final isToday = _selectedDate.year == DateTime.now().year &&
                    _selectedDate.month == DateTime.now().month &&
                    _selectedDate.day == DateTime.now().day;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Penjualan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDailyReport,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadDailyReport,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Date Selector Card
                    Card(
                      child: InkWell(
                        onTap: _selectDate,
                        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.paddingLarge),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    color: AppConstants.primaryColor,
                                  ),
                                  const SizedBox(width: AppConstants.paddingMedium),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isToday ? 'Hari Ini' : 'Tanggal Dipilih',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppConstants.textSecondary,
                                        ),
                                      ),
                                      Text(
                                        AppFormatter.formatDate(_selectedDate),
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: AppConstants.textSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            'Total Transaksi',
                            _todayTransactions.length.toString(),
                            Icons.receipt_long,
                            Colors.blue,
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingMedium),
                        Expanded(
                          child: _buildSummaryCard(
                            'Total Pendapatan',
                            AppFormatter.formatCurrency(totalRevenue),
                            Icons.attach_money,
                            Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Menu Sales Card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.paddingLarge),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.restaurant_menu,
                                  color: AppConstants.primaryColor,
                                ),
                                const SizedBox(width: AppConstants.paddingSmall),
                                const Text(
                                  'Penjualan per Menu',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: AppConstants.paddingLarge),
                            if (menuSales.isEmpty)
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                                  child: Text(
                                    'Belum ada penjualan',
                                    style: TextStyle(
                                      color: AppConstants.textSecondary,
                                    ),
                                  ),
                                ),
                              )
                            else
                              ...menuSales.entries.map((entry) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppConstants.paddingMedium,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          entry.key,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppConstants.primaryColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          '${entry.value} terjual',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppConstants.primaryColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Transaction List
                    if (_todayTransactions.isNotEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.paddingLarge),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.list,
                                    color: AppConstants.primaryColor,
                                  ),
                                  const SizedBox(width: AppConstants.paddingSmall),
                                  const Text(
                                    'Daftar Transaksi',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: AppConstants.paddingLarge),
                              ..._todayTransactions.map((transaction) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: AppConstants.paddingSmall,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'ID: ${transaction.id}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                          Text(
                                            AppFormatter.formatTime(transaction.tanggal),
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: AppConstants.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        AppFormatter.formatCurrency(transaction.totalHarga),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppConstants.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: color,
              size: 28,
            ),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: AppConstants.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
