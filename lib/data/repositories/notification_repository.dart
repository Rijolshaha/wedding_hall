import '../../data/models/notification_model.dart';

/// Simple notification repository interface for BLoC layer
abstract class NotificationRepository {
  Future<List<NotificationModel>> getNotifications({int page = 1});
  Future<int> getUnreadCount();
  Future<void> markAsRead(int id);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(int id);
  Future<void> clearAllNotifications();
}
