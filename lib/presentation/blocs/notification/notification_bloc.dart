import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/notification_repository.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository _notificationRepository;

  static const int _pageSize = 20;

  NotificationBloc({
    NotificationRepository? notificationRepository,
  })  : _notificationRepository = notificationRepository ?? GetIt.instance<NotificationRepository>(),
        super(const NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<LoadMoreNotifications>(_onLoadMoreNotifications);
    on<MarkAsRead>(_onMarkAsRead);
    on<MarkAllAsRead>(_onMarkAllAsRead);
    on<LoadUnreadCount>(_onLoadUnreadCount);
    on<RefreshNotifications>(_onRefreshNotifications);
    on<DeleteNotification>(_onDeleteNotification);
    on<ClearAllNotifications>(_onClearAllNotifications);
  }

  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    emit(const NotificationLoading());
    try {
      final notifications = await _notificationRepository.getNotifications(
        page: event.page ?? 1,
      );
      final unreadCount = await _notificationRepository.getUnreadCount();

      emit(NotificationsLoaded(
        notifications: notifications,
        unreadCount: unreadCount,
        hasMore: notifications.length >= _pageSize,
        currentPage: event.page ?? 1,
      ));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> _onLoadMoreNotifications(
    LoadMoreNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NotificationsLoaded || !currentState.hasMore) return;

    emit(NotificationsLoadingMore(
      notifications: currentState.notifications,
      unreadCount: currentState.unreadCount,
    ));

    try {
      final nextPage = currentState.currentPage + 1;
      final notifications = await _notificationRepository.getNotifications(page: nextPage);

      emit(NotificationsLoaded(
        notifications: [...currentState.notifications, ...notifications],
        unreadCount: currentState.unreadCount,
        hasMore: notifications.length >= _pageSize,
        currentPage: nextPage,
      ));
    } catch (e) {
      emit(currentState);
    }
  }

  Future<void> _onMarkAsRead(
    MarkAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    final currentState = state;
    try {
      await _notificationRepository.markAsRead(event.notificationId);

      // Update local state
      if (currentState is NotificationsLoaded) {
        final updatedNotifications = currentState.notifications.map((n) {
          if (n.id == event.notificationId) {
            return n.copyWith(isRead: true);
          }
          return n;
        }).toList();

        emit(currentState.copyWith(
          notifications: updatedNotifications,
          unreadCount: currentState.unreadCount > 0 
              ? currentState.unreadCount - 1 
              : 0,
        ));
      }

      emit(NotificationMarkedAsRead(event.notificationId));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> _onMarkAllAsRead(
    MarkAllAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    final currentState = state;
    try {
      await _notificationRepository.markAllAsRead();

      if (currentState is NotificationsLoaded) {
        final updatedNotifications = currentState.notifications.map((n) {
          return n.copyWith(isRead: true);
        }).toList();

        emit(currentState.copyWith(
          notifications: updatedNotifications,
          unreadCount: 0,
        ));
      }

      emit(const AllNotificationsMarkedAsRead());
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> _onLoadUnreadCount(
    LoadUnreadCount event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      final unreadCount = await _notificationRepository.getUnreadCount();
      emit(UnreadCountLoaded(unreadCount));

      // If we have loaded notifications, update the count
      final currentState = state;
      if (currentState is NotificationsLoaded) {
        emit(currentState.copyWith(unreadCount: unreadCount));
      }
    } catch (e) {
      // Silently fail for unread count
    }
  }

  Future<void> _onRefreshNotifications(
    RefreshNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      final notifications = await _notificationRepository.getNotifications(page: 1);
      final unreadCount = await _notificationRepository.getUnreadCount();

      emit(NotificationsLoaded(
        notifications: notifications,
        unreadCount: unreadCount,
        hasMore: notifications.length >= _pageSize,
        currentPage: 1,
      ));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> _onDeleteNotification(
    DeleteNotification event,
    Emitter<NotificationState> emit,
  ) async {
    final currentState = state;
    try {
      await _notificationRepository.deleteNotification(event.notificationId);

      if (currentState is NotificationsLoaded) {
        final deletedNotification = currentState.notifications
            .firstWhere((n) => n.id == event.notificationId);
        
        emit(currentState.copyWith(
          notifications: currentState.notifications
              .where((n) => n.id != event.notificationId)
              .toList(),
          unreadCount: !deletedNotification.isRead && currentState.unreadCount > 0
              ? currentState.unreadCount - 1
              : currentState.unreadCount,
        ));
      }

      emit(NotificationDeleted(event.notificationId));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> _onClearAllNotifications(
    ClearAllNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await _notificationRepository.clearAll();
      emit(const NotificationsLoaded(
        notifications: [],
        unreadCount: 0,
        hasMore: false,
        currentPage: 1,
      ));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }
}
