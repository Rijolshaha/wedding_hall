import 'package:equatable/equatable.dart';
import '../../../data/repositories/booking_repository.dart';

export '../../../data/repositories/booking_repository.dart'
    show CreateBookingRequest;

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class LoadBookings extends BookingEvent {
  final String? status;
  final int? page;
  const LoadBookings({this.status, this.page});

  @override
  List<Object?> get props => [status, page];
}

/// Load hall data + booked dates for the booking calendar screen
class LoadBookingData extends BookingEvent {
  final int hallId;
  const LoadBookingData(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class LoadMoreBookings extends BookingEvent {
  const LoadMoreBookings();
}

/// Create booking — used by booking_calendar_screen
class CreateBooking extends BookingEvent {
  final int hallId;
  final String eventDate;
  final int guestCount;
  final String phoneNumber;
  final String? notes;

  const CreateBooking({
    required this.hallId,
    required this.eventDate,
    required this.guestCount,
    required this.phoneNumber,
    this.notes,
  });

  @override
  List<Object?> get props => [hallId, eventDate, guestCount, phoneNumber, notes];
}

class UpdateBookingStatus extends BookingEvent {
  final int bookingId;
  final String status;
  const UpdateBookingStatus({required this.bookingId, required this.status});

  @override
  List<Object?> get props => [bookingId, status];
}

class CancelBooking extends BookingEvent {
  final int bookingId;
  const CancelBooking(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}

class RefreshBookings extends BookingEvent {
  const RefreshBookings();
}

class LoadBookingDetail extends BookingEvent {
  final int bookingId;
  const LoadBookingDetail(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}
