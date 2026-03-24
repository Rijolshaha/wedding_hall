import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/notification_model.dart';
import '../../models/paginated_response.dart';

part 'notification_service.g.dart';

/// Notification service interface for managing user notifications
@RestApi()
abstract class NotificationService {
  /// Factory constructor to create NotificationService with Dio client
  factory NotificationService(Dio dio, {String baseUrl}) = _NotificationService;

  /// Get paginated list of notifications
  /// 
  /// Parameters:
  /// - [page]: Page number for pagination
  @GET('api/v1/notifications/')
  Future<PaginatedResponse<NotificationModel>> getNotifications({
    @Query('page') int? page,
  });

  /// Get notification details by ID
  @GET('api/v1/notifications/{id}/')
  Future<NotificationModel> getNotificationById(@Path('id') String id);

  /// Mark a notification as read
  @POST('api/v1/notifications/{id}/mark_read/')
  Future<void> markAsRead(@Path('id') String id);

  /// Mark all notifications as read
  @POST('api/v1/notifications/mark_all_read/')
  Future<void> markAllAsRead();

  /// Get count of unread notifications
  /// 
  /// Returns the number of unread notifications
  @GET('api/v1/notifications/unread_count/')
  Future<int> getUnreadCount();

  /// Delete a notification (optional endpoint)
  @DELETE('api/v1/notifications/{id}/')
  Future<void> deleteNotification(@Path('id') String id);

  /// Get notification settings/preferences
  @GET('api/v1/notifications/settings/')
  Future<Map<String, dynamic>> getNotificationSettings();

  /// Update notification settings/preferences
  @PATCH('api/v1/notifications/settings/')
  Future<Map<String, dynamic>> updateNotificationSettings({
    @Body() required Map<String, dynamic> settings,
  });
}
