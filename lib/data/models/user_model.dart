import 'package:equatable/equatable.dart';

/// User model representing user data from API
/// Contains basic user information including role-based access
/// 
/// **Fields:**
/// - `id`: Unique identifier (read-only)
/// - `username`: User's unique username
/// - `email`: User's email address (nullable)
/// - `firstName`: User's first name
/// - `lastName`: User's last name  
/// - `role`: User role (user, owner, admin)
/// - `dateJoined`: Registration date (read-only)
class UserModel extends Equatable {
  final int id;
  final String username;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String role;
  final DateTime? dateJoined;

  const UserModel({
    required this.id,
    required this.username,
    this.email,
    this.firstName,
    this.lastName,
    required this.role,
    this.dateJoined,
  });

  /// Full name combining first and last name
  String get fullName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    }
    return firstName ?? lastName ?? username;
  }

  /// Check if user is admin
  bool get isAdmin => role == 'admin';

  /// Check if user is hall owner
  bool get isOwner => role == 'owner';

  /// Check if user is regular user
  bool get isUser => role == 'user';

  /// Create UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      username: json['username'] as String,
      email: json['email'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      role: json['role'] as String? ?? 'user',
      dateJoined: json['date_joined'] != null
          ? DateTime.parse(json['date_joined'] as String)
          : null,
    );
  }

  /// Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
      'date_joined': dateJoined?.toIso8601String(),
    };
  }

  /// Create a copy with updated fields
  UserModel copyWith({
    int? id,
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    String? role,
    DateTime? dateJoined,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      dateJoined: dateJoined ?? this.dateJoined,
    );
  }

  @override
  List<Object?> get props => [id, username, email, firstName, lastName, role, dateJoined];
}
