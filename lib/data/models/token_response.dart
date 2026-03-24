import 'package:equatable/equatable.dart';

/// TokenResponse model representing JWT authentication response
/// Contains access and refresh tokens for authenticated requests
/// 
/// **Fields:**
/// - `access`: JWT access token (short-lived, used for API requests)
/// - `refresh`: JWT refresh token (long-lived, used to get new access tokens)
/// - `username`: User's username (for login response)
/// - `password`: User's password (only for login request)
class TokenResponse extends Equatable {
  final String? access;
  final String? refresh;
  final String? username;
  final String? password;

  const TokenResponse({
    this.access,
    this.refresh,
    this.username,
    this.password,
  });

  /// Check if tokens are available
  bool get hasTokens => access != null && refresh != null;

  /// Get access token (throws if null)
  String get requireAccess => access ?? '';

  /// Get refresh token (throws if null)
  String get requireRefresh => refresh ?? '';

  /// Create TokenResponse from JSON
  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      username: json['username'] as String?,
      password: json['password'] as String?,
    );
  }

  /// Convert TokenResponse to JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
    };
  }

  /// Create TokenResponse for login request
  factory TokenResponse.login({
    required String username,
    required String password,
  }) {
    return TokenResponse(
      username: username,
      password: password,
    );
  }

  /// Create TokenResponse from token refresh response
  factory TokenResponse.fromRefresh(Map<String, dynamic> json) {
    return TokenResponse(
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
    );
  }

  /// Create a copy with updated fields
  TokenResponse copyWith({
    String? access,
    String? refresh,
    String? username,
    String? password,
  }) {
    return TokenResponse(
      access: access ?? this.access,
      refresh: refresh ?? this.refresh,
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  @override
  List<Object?> get props => [access, refresh, username, password];
}
