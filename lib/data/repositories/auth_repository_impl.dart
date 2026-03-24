import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../datasources/remote/auth_service.dart';
import '../models/auth_models.dart';
import '../models/token_response.dart';
import '../models/user_model.dart';
import '../models/profile_model.dart';
import '../services/storage_service.dart';
import 'auth_repository.dart';

/// Implementation of [AuthRepository] — simplified, no Either/dartz
class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;
  final StorageService _storageService;

  AuthRepositoryImpl(this._authService, this._storageService);

  @override
  Future<TokenResponse> login({
    required String email,
    required String password,
  }) async {
    final result = await _authService.login(
      username: email,
      password: password,
    );
    await _storageService.saveTokens(
      result.requireAccess,
      result.requireRefresh,
    );
    return result;
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    final data = RegisterModel(
      username: email,
      email: email,
      firstName: name,
      password: password,
      password2: password,
    );
    final result = await _authService.register(userData: data);
    return result;
  }

  @override
  Future<TokenResponse> refreshToken() async {
    final refresh = _storageService.getRefreshToken();
    if (refresh == null) throw Exception('No refresh token');
    final result = await _authService.refreshToken(refreshToken: refresh);
    await _storageService.saveTokens(
      result.requireAccess,
      result.requireRefresh,
    );
    return result;
  }

  @override
  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (_) {}
    await _storageService.clearTokens();
    await _storageService.clearUserData();
  }

  @override
  Future<bool> isAuthenticated() async {
    return _storageService.isAuthenticated();
  }

  @override
  Future<ProfileModel> getProfile() async {
    // AuthService doesn't have a profile endpoint — stub returns minimal profile
    // In a real app, wire this to UserService.getExtendedProfile()
    final username = _storageService.getUsername() ?? '';
    final userId = _storageService.getUserId() ?? 0;
    return ProfileModel(id: userId, username: username);
  }
}
