import '../../data/models/models.dart';
import '../repositories/auth_repository.dart';

/// Use case for user login
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<TokenResponse> call({
    required String username,
    required String password,
  }) async {
    final response = await repository.login(
      username: username,
      password: password,
    );

    // Save tokens after successful login
    if (response.hasTokens) {
      await repository.saveTokens(
        accessToken: response.requireAccess,
        refreshToken: response.requireRefresh,
      );
    }

    return response;
  }
}

/// Use case for user registration
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<RegisterModel> call({
    required String username,
    required String email,
    required String password,
    required String password2,
    String? firstName,
    String? lastName,
    String role = 'user',
  }) async {
    return repository.register(
      username: username,
      email: email,
      password: password,
      password2: password2,
      firstName: firstName,
      lastName: lastName,
      role: role,
    );
  }
}

/// Use case for getting user profile
class GetProfileUseCase {
  final AuthRepository repository;

  GetProfileUseCase(this.repository);

  Future<ProfileModel> call() async {
    return repository.getProfile();
  }
}

/// Use case for updating user profile
class UpdateProfileUseCase {
  final AuthRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<ProfileModel> call(ProfileModel profile) async {
    return repository.updateProfile(profile);
  }
}

/// Use case for user logout
class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<void> call() async {
    await repository.logout();
  }
}

/// Use case for checking authentication status
class CheckAuthStatusUseCase {
  final AuthRepository repository;

  CheckAuthStatusUseCase(this.repository);

  Future<bool> call() async {
    return repository.isLoggedIn();
  }
}

/// Use case for refreshing token
class RefreshTokenUseCase {
  final AuthRepository repository;

  RefreshTokenUseCase(this.repository);

  Future<TokenResponse> call(String refreshToken) async {
    final response = await repository.refreshToken(refreshToken);

    // Save new tokens
    if (response.hasTokens) {
      await repository.saveTokens(
        accessToken: response.requireAccess,
        refreshToken: response.requireRefresh,
      );
    }

    return response;
  }
}
