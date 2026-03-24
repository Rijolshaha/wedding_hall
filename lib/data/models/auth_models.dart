import 'package:equatable/equatable.dart';

/// Login request model for user authentication
/// 
/// **Fields:**
/// - `username`: User's username
/// - `password`: User's password (write-only, never returned)
class LoginModel extends Equatable {
  final String username;
  final String password;

  const LoginModel({
    required this.username,
    required this.password,
  });

  /// Create LoginModel from JSON
  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      username: json['username'] as String,
      password: json['password'] as String,
    );
  }

  /// Convert LoginModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
    };
  }

  @override
  List<Object?> get props => [username, password];
}

/// Register request model for new user registration
/// 
/// **Fields:**
/// - `username`: Unique username
/// - `email`: Email address (optional)
/// - `firstName`: User's first name
/// - `lastName`: User's last name
/// - `password`: Password (min 6 characters)
/// - `password2`: Password confirmation
/// - `role`: User role (user, owner, admin)
class RegisterModel extends Equatable {
  final String username;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String password;
  final String password2;
  final String role;

  const RegisterModel({
    required this.username,
    this.email,
    this.firstName,
    this.lastName,
    required this.password,
    required this.password2,
    this.role = 'user',
  });

  /// Create RegisterModel from JSON
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      username: json['username'] as String,
      email: json['email'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      password: json['password'] as String,
      password2: json['password2'] as String,
      role: json['role'] as String? ?? 'user',
    );
  }

  /// Convert RegisterModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'password': password,
      'password2': password2,
      'role': role,
    };
  }

  /// Create a copy with updated fields
  RegisterModel copyWith({
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    String? password,
    String? password2,
    String? role,
  }) {
    return RegisterModel(
      username: username ?? this.username,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      password: password ?? this.password,
      password2: password2 ?? this.password2,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [
        username,
        email,
        firstName,
        lastName,
        password,
        password2,
        role,
      ];
}
