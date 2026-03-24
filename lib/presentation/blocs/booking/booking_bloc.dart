import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/booking_repository.dart';
import '../../../data/repositories/hall_repository.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository _bookingRepository;
  final HallRepository _hallRepository;

  static const int _pageSize = 10;
  String? _currentStatus;

  BookingBloc({
    BookingRepository? bookingRepository,
    HallRepository? hallRepository,
  })  : _bookingRepository =
            bookingRepository ?? GetIt.instance<BookingRepository>(),
        _hallRepository =
            hallRepository ?? GetIt.instance<HallRepository>(),
        super(const BookingInitial()) {
    on<LoadBookingData>(_onLoadBookingData);
    on<LoadBookings>(_onLoadBookings);
    on<LoadMoreBookings>(_onLoadMoreBookings);
    on<CreateBooking>(_onCreateBooking);
    on<UpdateBookingStatus>(_onUpdateBookingStatus);
    on<CancelBooking>(_onCancelBooking);
    on<RefreshBookings>(_onRefreshBookings);
    on<LoadBookingDetail>(_onLoadBookingDetail);
  }

  /// Load hall info + booked dates for the calendar screen
  Future<void> _onLoadBookingData(
    LoadBookingData event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final hall = await _hallRepository.getHallDetail(event.hallId);
      final now = DateTime.now();
      final bookedDates = await _bookingRepository.getBookedDates(event.hallId);
      emit(BookingDataLoaded(hall: hall, bookedDates: bookedDates));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onLoadBookings(
    LoadBookings event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      _currentStatus = event.status;
      final bookings = await _bookingRepository.getBookings(
        page: event.page ?? 1,
        status: event.status,
      );
      emit(BookingsLoaded(
        bookings: bookings,
        hasMore: bookings.length >= _pageSize,
        currentPage: event.page ?? 1,
        statusFilter: event.status,
      ));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onLoadMoreBookings(
    LoadMoreBookings event,
    Emitter<BookingState> emit,
  ) async {
    final currentState = state;
    if (currentState is! BookingsLoaded || !currentState.hasMore) return;

    emit(BookingLoadingMore(bookings: currentState.bookings));
    try {
      final nextPage = currentState.currentPage + 1;
      final bookings = await _bookingRepository.getBookings(
        page: nextPage,
        status: _currentStatus,
      );
      emit(BookingsLoaded(
        bookings: [...currentState.bookings, ...bookings],
        hasMore: bookings.length >= _pageSize,
        currentPage: nextPage,
        statusFilter: _currentStatus,
      ));
    } catch (e) {
      emit(currentState);
    }
  }

  Future<void> _onCreateBooking(
    CreateBooking event,
    Emitter<BookingState> emit,
  ) async {
    // Keep hall data visible while submitting
    final prevState = state;
    emit(const BookingSubmitting());
    try {
      final request = CreateBookingRequest(
        hallId: event.hallId,
        eventDate: DateTime.parse(event.eventDate),
        guestCount: event.guestCount,
        phoneNumber: event.phoneNumber,
        notes: event.notes,
      );
      final booking = await _bookingRepository.createBooking(request);
      emit(BookingSuccess(booking.id));
    } catch (e) {
      if (prevState is BookingDataLoaded) {
        emit(BookingError(e.toString(), hall: prevState.hall));
      } else {
        emit(BookingError(e.toString()));
      }
    }
  }

  Future<void> _onUpdateBookingStatus(
    UpdateBookingStatus event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final booking = await _bookingRepository.updateBookingStatus(
        event.bookingId,
        event.status,
      );
      emit(BookingUpdated(booking));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onCancelBooking(
    CancelBooking event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      await _bookingRepository.cancelBooking(event.bookingId);
      emit(BookingCancelled(event.bookingId));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onRefreshBookings(
    RefreshBookings event,
    Emitter<BookingState> emit,
  ) async {
    try {
      final bookings = await _bookingRepository.getBookings(
        page: 1,
        status: _currentStatus,
      );
      emit(BookingsLoaded(
        bookings: bookings,
        hasMore: bookings.length >= _pageSize,
        currentPage: 1,
        statusFilter: _currentStatus,
      ));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> _onLoadBookingDetail(
    LoadBookingDetail event,
    Emitter<BookingState> emit,
  ) async {
    emit(const BookingLoading());
    try {
      final booking = await _bookingRepository.getBookingDetail(event.bookingId);
      emit(BookingDetailLoaded(booking));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }
}
