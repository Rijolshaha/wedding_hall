import 'package:equatable/equatable.dart';

/// Simple user info embedded in a comment
class CommentUserInfo {
  final int? id;
  final String? name;
  final String? photo;

  const CommentUserInfo({this.id, this.name, this.photo});

  factory CommentUserInfo.fromJson(Map<String, dynamic> json) {
    return CommentUserInfo(
      id: json['id'] as int?,
      name: json['name'] as String? ?? json['username'] as String?,
      photo: json['photo'] as String? ?? json['avatar'] as String?,
    );
  }
}

/// Comment model representing user comments/reviews on halls
/// FIX: Added 'user' as CommentUserInfo object so UI can access user.name and user.photo
class CommentModel extends Equatable {
  final int id;
  final CommentUserInfo? user;
  final int? hall;
  final int? parent;
  final String? text;
  final bool isApproved;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? rating;
  final int likes;
  final int dislikes;
  final bool isLiked;
  final bool isDisliked;

  const CommentModel({
    required this.id,
    this.user,
    this.hall,
    this.parent,
    this.text,
    this.isApproved = false,
    this.createdAt,
    this.updatedAt,
    this.rating,
    this.likes = 0,
    this.dislikes = 0,
    this.isLiked = false,
    this.isDisliked = false,
  });

  /// Alias for text field (used by hall_detail_screen.dart)
  String? get content => text;

  bool get isReply => parent != null;

  String get formattedDate {
    if (createdAt == null) return '';
    final now = DateTime.now();
    final difference = now.difference(createdAt!);
    if (difference.inDays > 0) return '${difference.inDays} kun oldin';
    if (difference.inHours > 0) return '${difference.inHours} soat oldin';
    if (difference.inMinutes > 0) return '${difference.inMinutes} daqiqa oldin';
    return 'Hozir';
  }

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    // Support both nested user object and flat user_name/user_photo fields
    CommentUserInfo? userInfo;
    if (json['user'] is Map<String, dynamic>) {
      userInfo = CommentUserInfo.fromJson(json['user'] as Map<String, dynamic>);
    } else {
      final userId = json['user'] as int?;
      final userName = json['user_name'] as String?;
      final userPhoto = json['user_photo'] as String?;
      if (userId != null || userName != null) {
        userInfo = CommentUserInfo(id: userId, name: userName, photo: userPhoto);
      }
    }

    return CommentModel(
      id: json['id'] as int,
      user: userInfo,
      hall: json['hall'] as int?,
      parent: json['parent'] as int?,
      text: json['text'] as String?,
      isApproved: json['is_approved'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      rating: json['rating'] as int?,
      likes: json['likes'] as int? ?? 0,
      dislikes: json['dislikes'] as int? ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      isDisliked: json['is_disliked'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hall': hall,
      'parent': parent,
      'text': text,
      if (rating != null) 'rating': rating,
    };
  }

  CommentModel copyWith({
    int? id,
    CommentUserInfo? user,
    int? hall,
    int? parent,
    String? text,
    bool? isApproved,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? rating,
    int? likes,
    int? dislikes,
    bool? isLiked,
    bool? isDisliked,
  }) {
    return CommentModel(
      id: id ?? this.id,
      user: user ?? this.user,
      hall: hall ?? this.hall,
      parent: parent ?? this.parent,
      text: text ?? this.text,
      isApproved: isApproved ?? this.isApproved,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rating: rating ?? this.rating,
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      isLiked: isLiked ?? this.isLiked,
      isDisliked: isDisliked ?? this.isDisliked,
    );
  }

  @override
  List<Object?> get props => [
        id, user?.id, hall, parent, text,
        isApproved, createdAt, updatedAt,
        rating, likes, dislikes, isLiked, isDisliked,
      ];
}
