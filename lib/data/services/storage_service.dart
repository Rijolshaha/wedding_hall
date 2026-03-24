import 'package:shared_preferences/shared_preferences.dart';

/// Storage service interface for handling local storage operations
/// Manages tokens and other local data using SharedPreferences
abstract class StorageService {
  /// Initialize the storage service
  Future<void> init();

  /// Save access token
  Future<void> saveAccessToken(String token);

  /// Get access token
  String? getAccessToken();

  /// Save refresh token
  Future<void> saveRefreshToken(String token);

  /// Get refresh token
  String? getRefreshToken();

  /// Save both tokens
  Future<void> saveTokens(String accessToken, String refreshToken);

  /// Clear all tokens
  Future<void> clearTokens();

  /// Check if user is authenticated (has valid tokens)
  bool isAuthenticated();

  /// Save user ID
  Future<void> saveUserId(int userId);

  /// Get user ID
  int? getUserId();

  /// Save username
  Future<void> saveUsername(String username);

  /// Get username
  String? getUsername();

  /// Clear all user data
  Future<void> clearUserData();

  /// Clear all data
  Future<void> clearAll();
}

/// Implementation of StorageService using SharedPreferences
class StorageServiceImpl implements StorageService {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _usernameKey = 'username';

  SharedPreferences? _prefs;

  StorageServiceImpl();

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get _preferences {
    if (_prefs == null) {
      throw StateError('StorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  @override
  Future<void> saveAccessToken(String token) async {
    await _preferences.setString(_accessTokenKey, token);
  }

  @override
  String? getAccessToken() {
    return _preferences.getString(_accessTokenKey);
  }

  @override
  Future<void> saveRefreshToken(String token) async {
    await _preferences.setString(_refreshTokenKey, token);
  }

  @override
  String? getRefreshToken() {
    return _preferences.getString(_refreshTokenKey);
  }

  @override
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await Future.wait([
      saveAccessToken(accessToken),
      saveRefreshToken(refreshToken),
    ]);
  }

  @override
  Future<void> clearTokens() async {
    await Future.wait([
      _preferences.remove(_accessTokenKey),
      _preferences.remove(_refreshTokenKey),
    ]);
  }

  @override
  bool isAuthenticated() {
    final accessToken = getAccessToken();
    final refreshToken = getRefreshToken();
    return accessToken != null && accessToken.isNotEmpty && 
           refreshToken != null && refreshToken.isNotEmpty;
  }

  @override
  Future<void> saveUserId(int userId) async {
    await _preferences.setInt(_userIdKey, userId);
  }

  @override
  int? getUserId() {
    return _preferences.getInt(_userIdKey);
  }

  @override
  Future<void> saveUsername(String username) async {
    await _preferences.setString(_usernameKey, username);
  }

  @override
  String? getUsername() {
    return _preferences.getString(_usernameKey);
  }

  @override
  Future<void> clearUserData() async {
    await Future.wait([
      _preferences.remove(_userIdKey),
      _preferences.remove(_usernameKey),
    ]);
  }

  @override
  Future<void> clearAll() async {
    await _preferences.clear();
  }
}
