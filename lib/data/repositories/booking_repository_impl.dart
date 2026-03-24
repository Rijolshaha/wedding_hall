import '../datasources/remote/booking_service.dart';
import '../models/booking_model.dart';
import '../models/hall_model.dart';
import 'booking_repository.dart';
import 'hall_repository.dart';

/// Implementation of [BookingRepository] — no Either/dartz
class BookingRepositoryImpl implements BookingRepository {
  final BookingService _bookingService;
  final HallRepository? _hallRepository;

  BookingRepositoryImpl(this._bookingService, {HallRepository? hallRepository})
      : _hallRepository = hallRepository;

  @override
  Future<List<BookingModel>> getBookings({int page = 1, String? status}) async {
    final result = await _bookingService.getBookings(page: page, status: status);
    return result.data;
  }

  @override
  Future<BookingModel> createBooking(CreateBookingRequest request) async {
    final serviceRequest = BookingCreateRequest(
      hallId: request.hallId.toString(),
      eventDate: request.eventDate.toIso8601String().split('T')[0],
      guestCount: request.guestCount,
      phoneNumber: request.phoneNumber,
      startTime: request.startTime,
      endTime: request.endTime,
      notes: request.notes,
      services: request.services?.map((e) => e.toString()).toList(),
    );
    return await _bookingService.createBooking(bookingData: serviceRequest);
  }

  @override
  Future<BookingModel> getBookingDetail(int id) async {
    return await _bookingService.getBookingById(id.toString());
  }

  @override
  Future<BookingModel> updateBookingStatus(int id, String status) async {
    return await _bookingService.patchBooking(
      id: id.toString(),
      bookingData: {'status': status},
    );
  }

  @override
  Future<void> cancelBooking(int id) async {
    await _bookingService.cancelBooking(id.toString());
  }

  @override
  Future<List<DateTime>> getBookedDates(int hallId) async {
    try {
      // Use hall availability endpoint if available
      if (_hallRepository != null) {
        final now = DateTime.now();
        return await _hallRepository!.getAvailability(hallId, now.month, now.year);
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<DateTime>> getBookedDatesByMonth(
      int hallId, int month, int year) async {
    try {
      if (_hallRepository != null) {
        return await _hallRepository!.getAvailability(hallId, month, year);
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
