import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/user_model.dart';
import '../../models/profile_model.dart';

part 'user_service.g.dart';

/// User service interface for managing user profile and account
@RestApi()
abstract class UserService {
  /// Factory constructor to create UserService with Dio client
  factory UserService(Dio dio, {String baseUrl}) = _UserService;

  /// Get current user details
  /// 
  /// Returns the currently authenticated user's data
  @GET('api/v1/accounts/me/')
  Future<UserModel> getProfile();

  /// Update current user details (full update)
  /// 
  /// Parameters:
  /// - [data]: Complete user data to update
  @PUT('api/v1/accounts/me/')
  Future<UserModel> updateProfile({
    @Body() required Map<String, dynamic> data,
  });

  /// Partially update current user details
  /// 
  /// Only provided fields will be updated
  @PATCH('api/v1/accounts/me/')
  Future<UserModel> patchProfile({
    @Body() required Map<String, dynamic> data,
  });

  /// Get user profile (extended profile information)
  /// 
  /// Returns profile with additional details like avatar, phone, etc.
  @GET('api/v1/accounts/profile/')
  Future<ProfileModel> getExtendedProfile();

  /// Update user profile (full update)
  @PUT('api/v1/accounts/profile/')
  Future<ProfileModel> updateExtendedProfile({
    @Body() required ProfileUpdateRequest profileData,
  });

  /// Partially update user profile
  @PATCH('api/v1/accounts/profile/')
  Future<ProfileModel> patchExtendedProfile({
    @Body() required ProfileUpdateRequest profileData,
  });

  /// Upload user avatar
  /// 
  /// Parameters:
  /// - [file]: Avatar image file
  /// - [fileName]: Optional custom file name
  @MultiPart()
  @POST('api/v1/accounts/profile/upload_avatar/')
  Future<ProfileModel> uploadAvatar({
    @Part() required MultipartFile file,
    @Query('file_name') String? fileName,
  });

  /// Delete user avatar
  @DELETE('api/v1/accounts/profile/delete_avatar/')
  Future<void> deleteAvatar();

  /// Change user password
  /// 
  /// Parameters:
  /// - [currentPassword]: Current password for verification
  /// - [newPassword]: New password to set
  @POST('api/v1/accounts/change_password/')
  Future<void> changePassword({
    @Field('current_password') required String currentPassword,
    @Field('new_password') required String newPassword,
  });

  /// Request password reset
  /// 
  /// Sends a password reset email to the user
  @POST('api/v1/accounts/password_reset/')
  Future<void> requestPasswordReset({
    @Field('email') required String email,
  });

  /// Confirm password reset
  /// 
  /// Parameters:
  /// - [uid]: User ID from reset email
  /// - [token]: Reset token from email
  /// - [newPassword]: New password
  @POST('api/v1/accounts/password_reset_confirm/')
  Future<void> confirmPasswordReset({
    @Field('uid') required String uid,
    @Field('token') required String token,
    @Field('new_password') required String newPassword,
  });

  /// Delete user account
  /// 
  /// Permanently deletes the user account
  @DELETE('api/v1/accounts/me/delete/')
  Future<void> deleteAccount();
}

/// Request model for updating user profile
class ProfileUpdateRequest {
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? email;
  final String? bio;
  final String? address;

  ProfileUpdateRequest({
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.email,
    this.bio,
    this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (bio != null) 'bio': bio,
      if (address != null) 'address': address,
    };
  }
}
