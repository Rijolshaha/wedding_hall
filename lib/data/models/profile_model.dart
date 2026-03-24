import 'package:equatable/equatable.dart';

/// Profile model representing extended user profile information
/// Contains additional user details like avatar, phone, address, bio
/// 
/// **Fields:**
/// - `id`: Unique profile identifier (read-only)
/// - `username`: User's username (read-only)
/// - `email`: User's email (read-only)
/// - `fullName`: User's full name (read-only)
/// - `phone`: Contact phone number
/// - `avatar`: Profile picture URL
/// - `address`: User's address
/// - `bio`: User biography/description
/// - `createdAt`: Profile creation date (read-only)
/// - `updatedAt`: Last update date (read-only)
class ProfileModel extends Equatable {
  final int id;
  final String username;
  final String? email;
  final String? fullName;
  final String? phone;
  final String? avatar;
  final String? address;
  final String? bio;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfileModel({
    required this.id,
    required this.username,
    this.email,
    this.fullName,
    this.phone,
    this.avatar,
    this.address,
    this.bio,
    this.createdAt,
    this.updatedAt,
  });

  /// Get initials for avatar fallback
  String get initials {
    if (fullName != null && fullName!.isNotEmpty) {
      final parts = fullName!.trim().split(' ');
      if (parts.length >= 2) {
        return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      }
      return parts[0][0].toUpperCase();
    }
    return username.isNotEmpty ? username[0].toUpperCase() : '?';
  }

  /// Create ProfileModel from JSON
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as int,
      username: json['username'] as String,
      email: json['email'] as String?,
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      address: json['address'] as String?,
      bio: json['bio'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  /// Convert ProfileModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'full_name': fullName,
      'phone': phone,
      'avatar': avatar,
      'address': address,
      'bio': bio,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Create a copy with updated fields
  ProfileModel copyWith({
    int? id,
    String? username,
    String? email,
    String? fullName,
    String? phone,
    String? avatar,
    String? address,
    String? bio,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      address: address ?? this.address,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        username,
        email,
        fullName,
        phone,
        avatar,
        address,
        bio,
        createdAt,
        updatedAt,
      ];
}

/// Request model for updating user profile
class UpdateProfileRequest {
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? email;
  final String? bio;
  final String? address;

  UpdateProfileRequest({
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
