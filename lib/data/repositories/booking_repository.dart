import '../models/booking_model.dart';

export '../models/booking_model.dart';

/// FIX #4: CreateBookingRequest only defined here (removed duplicate from booking_model.dart)
/// Single unified request model for creating a booking
class CreateBookingRequest {
  final int hallId;
  final DateTime eventDate;
  final int guestCount;
  final String phoneNumber;
  final String? startTime;
  final String? endTime;
  final String? notes;
  final List<int>? services;

  CreateBookingRequest({
    required this.hallId,
    required this.eventDate,
    required this.guestCount,
    required this.phoneNumber,
    this.startTime,
    this.endTime,
    this.notes,
    this.services,
  });

  Map<String, dynamic> toJson() {
    return {
      'hall': hallId.toString(),
      'event_date': eventDate.toIso8601String().split('T')[0],
      'guest_count': guestCount,
      'phone_number': phoneNumber,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (notes != null) 'notes': notes,
      if (services != null)
        'services': services?.map((e) => e.toString()).toList(),
    };
  }
}

/// Booking repository interface for BLoC layer
abstract class BookingRepository {
  Future<List<BookingModel>> getBookings({int page = 1, String? status});
  Future<BookingModel> createBooking(CreateBookingRequest request);
  Future<BookingModel> getBookingDetail(int id);
  Future<BookingModel> updateBookingStatus(int id, String status);
  Future<void> cancelBooking(int id);
  Future<List<DateTime>> getBookedDates(int hallId);
  Future<List<DateTime>> getBookedDatesByMonth(int hallId, int month, int year);
}
