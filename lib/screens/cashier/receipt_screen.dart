import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../models/transaction.dart';
import '../../utils/constants.dart';
import '../../utils/formatter.dart';
import 'cashier_home_screen.dart';

class ReceiptScreen extends StatelessWidget {
  final Transaction transaction;
  final User user;

  const ReceiptScreen({
    super.key,
    required this.transaction,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bukti Pembayaran'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Success Icon
            Center(
              child: Container(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                decoration: BoxDecoration(
                  color: AppConstants.successColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 80,
                  color: AppConstants.successColor,
                ),
              ),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            
            const Text(
              'TRANSAKSI BERHASIL',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.paddingLarge),

            // Receipt Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Center(
                      child: Column(
                        children: [
                          const Text(
                            'WARUNG MAKAN',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'ESTO EBUH',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppConstants.paddingSmall),
                          Text(
                            '=' * 40,
                            style: TextStyle(
                              color: AppConstants.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Transaction Info
                    _buildInfoRow('ID Transaksi', transaction.id),
                    _buildInfoRow(
                      'Tanggal',
                      AppFormatter.formatDate(transaction.tanggal),
                    ),
                    _buildInfoRow(
                      'Waktu',
                      AppFormatter.formatTime(transaction.tanggal),
                    ),
                    _buildInfoRow('Kasir', transaction.kasir),
                    
                    const SizedBox(height: AppConstants.paddingMedium),
                    Divider(color: AppConstants.textSecondary),
                    const SizedBox(height: AppConstants.paddingSmall),

                    // Items
                    const Text(
                      'RINCIAN PESANAN',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    
                    ...transaction.items.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppConstants.paddingSmall,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.nama,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '  ${item.qty} x ${AppFormatter.formatCurrency(item.harga)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppConstants.textSecondary,
                                  ),
                                ),
                                Text(
                                  AppFormatter.formatCurrency(item.subtotal),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),

                    const SizedBox(height: AppConstants.paddingSmall),
                    Divider(color: AppConstants.textSecondary),
                    const SizedBox(height: AppConstants.paddingSmall),

                    // Total
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'TOTAL PEMBAYARAN',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          AppFormatter.formatCurrency(transaction.totalHarga),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppConstants.paddingMedium),
                    Center(
                      child: Text(
                        '=' * 40,
                        style: TextStyle(
                          color: AppConstants.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    const Center(
                      child: Text(
                        'Terima Kasih',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppConstants.paddingLarge),

            // Done Button
            ElevatedButton(
              onPressed: () {
                // Kembali ke cashier home
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CashierHomeScreen(user: user),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.secondaryColor,
                padding: const EdgeInsets.symmetric(
                  vertical: AppConstants.paddingMedium,
                ),
              ),
              child: const Text(
                'SELESAI',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppConstants.textSecondary,
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
