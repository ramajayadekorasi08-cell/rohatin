import 'package:flutter/material.dart';

class AppConstants {
  // MockAPI Base URL
  static const String baseUrl = 'https://695929486c3282d9f1d6c46b.mockapi.io';
  
  // API Endpoints
  static const String usersEndpoint = '/users';
  static const String menuEndpoint = '/menu';
  static const String transactionsEndpoint = '/transactions';

  // App Colors - Modern & Vibrant
  static const Color primaryColor = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);
  
  static const Color secondaryColor = Color(0xFF10B981); // Emerald
  static const Color secondaryDark = Color(0xFF059669);
  static const Color secondaryLight = Color(0xFF34D399);
  
  static const Color accentColor = Color(0xFFF59E0B); // Amber
  static const Color errorColor = Color(0xFFEF4444); // Red
  static const Color warningColor = Color(0xFFF59E0B); // Amber
  static const Color successColor = Color(0xFF10B981); // Emerald
  static const Color infoColor = Color(0xFF3B82F6); // Blue
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937); // Gray 800
  static const Color textSecondary = Color(0xFF6B7280); // Gray 500
  static const Color textWhite = Colors.white;
  static const Color textMuted = Color(0xFF9CA3AF); // Gray 400

  // Background Colors
  static const Color backgroundColor = Color(0xFFF9FAFB); // Gray 50
  static const Color cardColor = Colors.white;
  static const Color surfaceColor = Color(0xFFF3F4F6); // Gray 100
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], // Indigo to Purple
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)], // Emerald gradient
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEF4444)], // Amber to Red
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Kategori Menu
  static const String kategoriPaket = 'paket';
  static const String kategoriTambahan = 'tambahan';

  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleKasir = 'kasir';

  // Padding & Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border Radius
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;
}
