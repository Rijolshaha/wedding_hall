import 'package:dio/dio.dart';
import '../datasources/remote/user_service.dart';
import '../models/profile_model.dart';
import 'user_repository.dart';

/// Implementation of [UserRepository] — no Either/dartz
class UserRepositoryImpl implements UserRepository {
  final UserService _userService;

  UserRepositoryImpl(this._userService);

  @override
  Future<ProfileModel> getProfile() async {
    return await _userService.getExtendedProfile();
  }

  @override
  Future<ProfileModel> updateProfile(UpdateProfileRequest request) async {
    final profileRequest = ProfileUpdateRequest(
      firstName: request.firstName,
      lastName: request.lastName,
      phoneNumber: request.phoneNumber,
      email: request.email,
      bio: request.bio,
      address: request.address,
    );
    return await _userService.patchExtendedProfile(profileData: profileRequest);
  }

  @override
  Future<ProfileModel> uploadAvatar(String filePath) async {
    final multipartFile = await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last,
    );
    return await _userService.uploadAvatar(file: multipartFile);
  }

  @override
  Future<ProfileModel> removeAvatar() async {
    return await _userService.removeAvatar();
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _userService.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  @override
  Future<void> updatePhone(String phone) async {
    await _userService.updatePhone(phoneNumber: phone);
  }

  @override
  Future<void> verifyPhone(String code) async {
    await _userService.verifyPhone(code: code);
  }

  @override
  Future<void> deleteAccount(String password) async {
    await _userService.deleteAccount(password: password);
  }
}
