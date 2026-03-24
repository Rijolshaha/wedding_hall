import 'package:equatable/equatable.dart';

/// Rating model representing user ratings for halls
/// Contains rating score and user information
/// 
/// **Fields:**
/// - `id`: Unique rating identifier (read-only)
/// - `user`: User ID who rated (read-only)
/// - `userName`: User's display name (read-only)
/// - `hall`: Hall ID being rated
/// - `score`: Rating score (1-5)
/// - `createdAt`: Rating timestamp (read-only)
/// - `updatedAt`: Last update timestamp (read-only)
class RatingModel extends Equatable {
  final int id;
  final int? user;
  final String? userName;
  final int? hall;
  final int score;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const RatingModel({
    required this.id,
    this.user,
    this.userName,
    this.hall,
    required this.score,
    this.createdAt,
    this.updatedAt,
  });

  /// Check if rating is valid (1-5)
  bool get isValid => score >= 1 && score <= 5;

  /// Get rating as stars string (e.g., "★★★★★")
  String get starsDisplay {
    return '★' * score + '☆' * (5 - score);
  }

  /// Create RatingModel from JSON
  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['id'] as int,
      user: json['user'] as int?,
      userName: json['user_name'] as String?,
      hall: json['hall'] as int?,
      score: json['score'] as int,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  /// Convert RatingModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'hall': hall,
      'score': score,
    };
  }

  /// Create a copy with updated fields
  RatingModel copyWith({
    int? id,
    int? user,
    String? userName,
    int? hall,
    int? score,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RatingModel(
      id: id ?? this.id,
      user: user ?? this.user,
      userName: userName ?? this.userName,
      hall: hall ?? this.hall,
      score: score ?? this.score,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, user, userName, hall, score, createdAt, updatedAt];
}
