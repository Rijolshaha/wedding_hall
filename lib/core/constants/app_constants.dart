/// Application constants for Farg'ona Wedding app
/// Contains API endpoints, timeouts, and other app-wide constants
class AppConstants {
  AppConstants._();

  // API Configuration
  static const String baseUrl = 'https://api.fargonawedding.uz';
  static const String apiVersion = '/api/v1';
  static const String fullApiUrl = '$baseUrl$apiVersion';

  // API Endpoints
  static const String authLogin = '/accounts/login/';
  static const String authRegister = '/accounts/register/';
  static const String authProfile = '/accounts/profile/';
  static const String authMe = '/accounts/me/';

  static const String hallsEndpoint = '/halls/';
  static const String categoriesEndpoint = '/halls/categories/';
  static const String servicesEndpoint = '/services/';
  static const String photosEndpoint = '/halls/photos/';

  static const String bookingsEndpoint = '/bookings/';
  static const String bookingsApprove = '/approve/';
  static const String bookingsCancel = '/cancel/';

  static const String favoritesEndpoint = '/favorites/';
  static const String notificationsEndpoint = '/notifications/';
  static const String reviewsEndpoint = '/reviews/';
  static const String ratingsEndpoint = '/reviews/ratings/';

  // Token Endpoints
  static const String tokenCreate = '/token/';
  static const String tokenRefresh = '/token/refresh/';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts (in seconds)
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;
  static const int sendTimeout = 30;

  // Cache Configuration
  static const int cacheMaxAge = 5; // minutes
  static const int maxCacheSize = 50; // items

  // Image Configuration
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png', 'webp'];
  static const int maxImageSize = 10; // MB
  static const int thumbnailWidth = 200;
  static const int thumbnailHeight = 200;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 150;
  static const int maxDescriptionLength = 1000;
  static const int maxAddressLength = 500;

  // Date/Time Formats
  static const String dateFormat = 'dd.MM.yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd.MM.yyyy HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = "yyyy-MM-dd'T'HH:mm:ss'Z'";

  // Animation Durations (milliseconds)
  static const int shortAnimation = 200;
  static const int mediumAnimation = 300;
  static const int longAnimation = 500;

  // Rating
  static const int maxRating = 5;
  static const int minRating = 1;

  // Booking
  static const int minGuestCount = 1;
  static const int maxGuestCount = 10000;

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String onboardingKey = 'onboarding_completed';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';

  // App Info
  static const String appName = 'Farg\'ona Wedding';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
}
