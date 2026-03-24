import '../../data/models/models.dart';
import '../repositories/booking_repository.dart';

/// Use case for getting user's bookings
class GetBookingsUseCase {
  final BookingRepository repository;

  GetBookingsUseCase(this.repository);

  Future<PaginatedResponse<BookingModel>> call({
    int page = 1,
    int pageSize = 20,
    String? status,
    String? ordering,
  }) async {
    return repository.getBookings(
      page: page,
      pageSize: pageSize,
      status: status,
      ordering: ordering,
    );
  }
}

/// Use case for getting booking details
class GetBookingDetailUseCase {
  final BookingRepository repository;

  GetBookingDetailUseCase(this.repository);

  Future<BookingModel> call(int bookingId) async {
    return repository.getBookingById(bookingId);
  }
}

/// Use case for creating a new booking
class CreateBookingUseCase {
  final BookingRepository repository;

  CreateBookingUseCase(this.repository);

  Future<BookingModel> call({
    required int hallId,
    required DateTime eventDate,
    required int guestCount,
    String? notes,
  }) async {
    return repository.createBooking(
      hallId: hallId,
      eventDate: eventDate,
      guestCount: guestCount,
      notes: notes,
    );
  }
}

/// Use case for cancelling a booking
class CancelBookingUseCase {
  final BookingRepository repository;

  CancelBookingUseCase(this.repository);

  Future<BookingModel> call(int bookingId) async {
    return repository.cancelBooking(bookingId);
  }
}

/// Use case for approving a booking (owner/admin)
class ApproveBookingUseCase {
  final BookingRepository repository;

  ApproveBookingUseCase(this.repository);

  Future<BookingModel> call(int bookingId) async {
    return repository.approveBooking(bookingId);
  }
}

/// Use case for deleting a booking
class DeleteBookingUseCase {
  final BookingRepository repository;

  DeleteBookingUseCase(this.repository);

  Future<void> call(int bookingId) async {
    return repository.deleteBooking(bookingId);
  }
}

/// Use case for getting notifications
class GetNotificationsUseCase {
  final BookingRepository repository;

  GetNotificationsUseCase(this.repository);

  Future<PaginatedResponse<NotificationModel>> call({
    int page = 1,
    int pageSize = 20,
  }) async {
    return repository.getNotifications(
      page: page,
      pageSize: pageSize,
    );
  }
}

/// Use case for marking notification as read
class MarkNotificationReadUseCase {
  final BookingRepository repository;

  MarkNotificationReadUseCase(this.repository);

  Future<NotificationModel> call(int notificationId) async {
    return repository.markNotificationAsRead(notificationId);
  }
}

/// Use case for marking all notifications as read
class MarkAllNotificationsReadUseCase {
  final BookingRepository repository;

  MarkAllNotificationsReadUseCase(this.repository);

  Future<void> call() async {
    return repository.markAllNotificationsAsRead();
  }
}
