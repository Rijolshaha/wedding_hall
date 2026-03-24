import 'package:equatable/equatable.dart';

/// User entity representing core business data for a user
/// This is the domain layer representation
class UserEntity extends Equatable {
  final int id;
  final String username;
  final String? email;
  final String? fullName;
  final String? phone;
  final String? avatar;
  final String role;

  const UserEntity({
    required this.id,
    required this.username,
    this.email,
    this.fullName,
    this.phone,
    this.avatar,
    required this.role,
  });

  /// Check if user is admin
  bool get isAdmin => role == 'admin';

  /// Check if user is hall owner
  bool get isOwner => role == 'owner';

  /// Check if user is regular user
  bool get isUser => role == 'user';

  @override
  List<Object?> get props => [
        id,
        username,
        email,
        fullName,
        phone,
        avatar,
        role,
      ];
}
