import 'package:intl/intl.dart';

/// Helper utilities for the application
/// Contains date formatting, validation, and other utility functions
class AppUtils {
  AppUtils._();

  /// Format date for display
  static String formatDate(DateTime date) {
    return DateFormat('dd.MM.yyyy').format(date);
  }

  /// Format date time for display
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd.MM.yyyy HH:mm').format(dateTime);
  }

  /// Format date for API (ISO 8601)
  static String formatDateForApi(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Parse date from API response
  static DateTime? parseDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Format price in Uzbek Som (UZS)
  static String formatPrice(double price) {
    final formatter = NumberFormat('#,##0', 'uz_UZ');
    return '${formatter.format(price)} so\'m';
  }

  /// Format price without currency
  static String formatNumber(num number) {
    final formatter = NumberFormat('#,##0', 'uz_UZ');
    return formatter.format(number);
  }

  /// Format phone number
  static String formatPhoneNumber(String phone) {
    if (phone.length == 9 && int.tryParse(phone) != null) {
      return '+998 $phone';
    }
    return phone;
  }

  /// Validate email address
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Validate phone number (Uzbekistan format)
  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\+?998[0-9]{9}$');
    return phoneRegex.hasMatch(phone);
  }

  /// Validate password strength
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Xayrli tong!';
    } else if (hour < 17) {
      return 'Xayrli kun!';
    } else if (hour < 21) {
      return 'Xayrli kech!';
    } else {
      return 'Xayrli tun!';
    }
  }

  /// Calculate total price for booking
  static double calculateTotalPrice({
    required double pricePerSeat,
    required int guestCount,
  }) {
    return pricePerSeat * guestCount;
  }

  /// Get booking status text in Uzbek
  static String getBookingStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'Kutilmoqda';
      case 'confirmed':
        return 'Tasdiqlangan';
      case 'cancelled':
        return 'Bekor qilingan';
      default:
        return status;
    }
  }

  /// Get hall status text in Uzbek
  static String getHallStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return 'Faol';
      case 'inactive':
        return 'Nofaol';
      case 'pending':
        return 'Kutilmoqda';
      default:
        return status;
    }
  }

  /// Get user role text in Uzbek
  static String getUserRoleText(String role) {
    switch (role.toLowerCase()) {
      case 'user':
        return 'Foydalanuvchi';
      case 'owner':
        return 'To\'yxona egasi';
      case 'admin':
        return 'Administrator';
      default:
        return role;
    }
  }

  /// Truncate text with ellipsis
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  /// Generate initials from name
  static String getInitials(String name) {
    if (name.isEmpty) return '';
    final parts = name.trim().split(' ');
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }

  /// Check if string is empty or null
  static bool isNullOrEmpty(String? value) {
    return value == null || value.trim().isEmpty;
  }

  /// Check if list is empty or null
  static bool isNullOrEmptyList<T>(List<T>? list) {
    return list == null || list.isEmpty;
  }

  /// Format duration for display
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) {
      return '$hours soat $minutes daqiqa';
    }
    return '$minutes daqiqa';
  }

  /// Get relative time (e.g., "2 hours ago")
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} yil oldin';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} oy oldin';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} kun oldin';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} soat oldin';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} daqiqa oldin';
    } else {
      return 'Hozirgina';
    }
  }
}
