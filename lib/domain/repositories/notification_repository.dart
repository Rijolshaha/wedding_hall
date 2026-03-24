import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/notification_model.dart';
import '../../data/models/paginated_response.dart';

/// Notification repository interface
/// Handles user notifications operations
abstract class NotificationRepository {
  /// Get paginated list of notifications
  /// 
  /// Parameters:
  /// - [page]: Page number for pagination (default: 1)
  /// 
  /// Returns [PaginatedResponse] of [NotificationModel] on success
  Future<Either<Failure, PaginatedResponse<NotificationModel>>> getNotifications({
    int page = 1,
  });

  /// Mark a notification as read
  /// Returns void on success
  Future<Either<Failure, void>> markAsRead(int id);

  /// Mark all notifications as read
  /// Returns void on success
  Future<Either<Failure, void>> markAllAsRead();

  /// Get count of unread notifications
  /// Returns [int] count on success
  Future<Either<Failure, int>> getUnreadCount();
}
