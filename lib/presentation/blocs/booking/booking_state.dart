import 'package:equatable/equatable.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/models/hall_model.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

/// Submitting state (shown while CreateBooking is in progress)
class BookingSubmitting extends BookingState {
  const BookingSubmitting();
}

/// Hall data + booked dates loaded — ready to show calendar
class BookingDataLoaded extends BookingState {
  final HallModel hall;
  final List<DateTime> bookedDates;

  const BookingDataLoaded({
    required this.hall,
    this.bookedDates = const [],
  });

  @override
  List<Object?> get props => [hall, bookedDates];
}

class BookingsLoaded extends BookingState {
  final List<BookingModel> bookings;
  final bool hasMore;
  final int currentPage;
  final String? statusFilter;

  const BookingsLoaded({
    required this.bookings,
    this.hasMore = true,
    this.currentPage = 1,
    this.statusFilter,
  });

  @override
  List<Object?> get props => [bookings, hasMore, currentPage, statusFilter];

  BookingsLoaded copyWith({
    List<BookingModel>? bookings,
    bool? hasMore,
    int? currentPage,
    String? statusFilter,
  }) {
    return BookingsLoaded(
      bookings: bookings ?? this.bookings,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      statusFilter: statusFilter ?? this.statusFilter,
    );
  }
}

class BookingLoadingMore extends BookingState {
  final List<BookingModel> bookings;
  const BookingLoadingMore({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

/// Booking created successfully
class BookingSuccess extends BookingState {
  final int bookingId;
  const BookingSuccess(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}

class BookingCreated extends BookingState {
  final BookingModel booking;
  const BookingCreated(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingUpdated extends BookingState {
  final BookingModel booking;
  const BookingUpdated(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingCancelled extends BookingState {
  final int bookingId;
  const BookingCancelled(this.bookingId);

  @override
  List<Object?> get props => [bookingId];
}

class BookingDetailLoaded extends BookingState {
  final BookingModel booking;
  const BookingDetailLoaded(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingError extends BookingState {
  final String message;
  final HallModel? hall;

  const BookingError(this.message, {this.hall});

  @override
  List<Object?> get props => [message, hall];
}
