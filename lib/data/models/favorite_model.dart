import 'package:equatable/equatable.dart';

/// Favorite model representing user's favorited/saved halls
/// Links a user to their favorite hall
/// 
/// **Fields:**
/// - `id`: Unique favorite identifier (read-only)
/// - `user`: User ID who favorited (read-only)
/// - `hall`: Hall ID that was favorited
/// - `hallName`: Hall name (read-only)
/// - `createdAt`: When the hall was favorited (read-only)
class FavoriteModel extends Equatable {
  final int id;
  final int? user;
  final int? hall;
  final String? hallName;
  final DateTime? createdAt;

  const FavoriteModel({
    required this.id,
    this.user,
    this.hall,
    this.hallName,
    this.createdAt,
  });

  /// Alias for hall field (used by BLoC layer)
  int? get hallId => hall;

  /// Get formatted creation date
  String get formattedDate {
    if (createdAt == null) return '';
    final now = DateTime.now();
    final difference = now.difference(createdAt!);

    if (difference.inDays > 0) {
      return '${difference.inDays} kun oldin';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} soat oldin';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} daqiqa oldin';
    } else {
      return 'Hozir';
    }
  }

  /// Create FavoriteModel from JSON
  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'] as int,
      user: json['user'] as int?,
      hall: json['hall'] as int?,
      hallName: json['hall_name'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  /// Convert FavoriteModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'hall': hall,
    };
  }

  /// Create a copy with updated fields
  FavoriteModel copyWith({
    int? id,
    int? user,
    int? hall,
    String? hallName,
    DateTime? createdAt,
  }) {
    return FavoriteModel(
      id: id ?? this.id,
      user: user ?? this.user,
      hall: hall ?? this.hall,
      hallName: hallName ?? this.hallName,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, user, hall, hallName, createdAt];
}
