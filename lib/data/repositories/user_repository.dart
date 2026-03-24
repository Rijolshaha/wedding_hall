import '../models/profile_model.dart';

export '../models/profile_model.dart' show ProfileModel, UpdateProfileRequest;

/// Unified user repository interface for BLoC layer
abstract class UserRepository {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(UpdateProfileRequest request);
  Future<ProfileModel> uploadAvatar(String filePath);
  Future<ProfileModel> removeAvatar();
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
  Future<void> updatePhone(String phone);
  Future<void> verifyPhone(String code);
  Future<void> deleteAccount(String password);
}
