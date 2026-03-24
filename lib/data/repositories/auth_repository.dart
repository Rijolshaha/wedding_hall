import '../models/token_response.dart';
import '../models/user_model.dart';
import '../models/profile_model.dart';

/// Unified authentication repository interface for BLoC layer
/// FIX #2: Merged domain and data AuthRepository into one consistent interface
abstract class AuthRepository {
  /// Login with email and password, returns TokenResponse
  Future<TokenResponse> login({required String email, required String password});

  /// Register new user
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  });

  /// Refresh access token using stored refresh token
  Future<TokenResponse> refreshToken();

  /// Logout and clear local tokens
  Future<void> logout();

  /// Check if user has valid tokens stored
  Future<bool> isAuthenticated();

  /// Get current user profile
  Future<ProfileModel> getProfile();
}
