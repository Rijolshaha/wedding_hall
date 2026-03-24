class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://farganawedding.pythonanywhere.com';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  static const String onboardingKey = 'onboarding_done';
  static const String favoritesKey = 'favorites';

  // Pagination
  static const int pageSize = 10;

  // Map
  static const double fargonaLat = 40.3834;
  static const double fargonaLng = 71.7865;
  static const double defaultZoom = 13.0;

  // Supported locales
  static const List<String> supportedLanguages = ['uz', 'ru', 'en'];
}

// API Endpoints
class ApiEndpoints {
  ApiEndpoints._();

  // Auth
  static const String login = '/api/token/';
  static const String refreshToken = '/api/token/refresh/';
  static const String register = '/api/v1/accounts/register/';
  static const String me = '/api/v1/accounts/me/';
  static const String profileDetail = '/api/v1/accounts/profile/';

  // Halls
  static const String halls = '/api/v1/halls/';
  static const String categories = '/api/v1/halls/categories/';

  // Bookings
  static const String bookings = '/api/v1/bookings/';

  // Reviews
  static const String ratings = '/api/v1/reviews/ratings/';
  static const String comments = '/api/v1/reviews/comments/';
  static const String favorites = '/api/v1/reviews/favorites/';

  // Notifications
  static const String notifications = '/api/v1/notifications/';
  static const String unreadCount = '/api/v1/notifications/unread_count/';
}
