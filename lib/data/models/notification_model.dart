import 'package:equatable/equatable.dart';

/// Notification model representing in-app notifications
/// Contains notification content and read status tracking
/// 
/// **Fields:**
/// - `id`: Unique notification identifier (read-only)
/// - `title`: Notification title
/// - `message`: Notification body text
/// - `isRead`: Whether notification has been read
/// - `createdAt`: Notification timestamp (read-only)
class NotificationModel extends Equatable {
  final int id;
  final String? title;
  final String? message;
  final bool isRead;
  final DateTime? createdAt;

  const NotificationModel({
    required this.id,
    this.title,
    this.message,
    this.isRead = false,
    this.createdAt,
  });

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

  /// Create NotificationModel from JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int,
      title: json['title'] as String?,
      message: json['message'] as String?,
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  /// Convert NotificationModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'is_read': isRead,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  /// Create a copy with updated fields
  NotificationModel copyWith({
    int? id,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, title, message, isRead, createdAt];
}
