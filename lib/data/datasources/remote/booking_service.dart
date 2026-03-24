import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/booking_model.dart';
import '../../models/paginated_response.dart';

part 'booking_service.g.dart';

/// Booking service interface for managing hall bookings
@RestApi()
abstract class BookingService {
  /// Factory constructor to create BookingService with Dio client
  factory BookingService(Dio dio, {String baseUrl}) = _BookingService;

  /// Get paginated list of bookings with optional filters
  /// 
  /// Parameters:
  /// - [page]: Page number for pagination
  /// - [status]: Filter by booking status (pending, approved, cancelled, completed)
  /// - [search]: Search by booking reference or hall name
  /// - [ordering]: Order by field (e.g., '-created_at', 'event_date')
  @GET('api/v1/bookings/')
  Future<PaginatedResponse<BookingModel>> getBookings({
    @Query('page') int? page,
    @Query('status') String? status,
    @Query('search') String? search,
    @Query('ordering') String? ordering,
  });

  /// Get booking details by ID
  @GET('api/v1/bookings/{id}/')
  Future<BookingModel> getBookingById(@Path('id') String id);

  /// Create a new booking
  /// 
  /// Required fields:
  /// - [hallId]: The hall ID
  /// - [eventDate]: Date of the event
  /// - [guestCount]: Number of guests
  /// - [phoneNumber]: Contact phone number
  /// 
  /// Optional fields:
  /// - [startTime]: Event start time
  /// - [endTime]: Event end time
  /// - [notes]: Additional notes
  /// - [services]: List of service IDs
  @POST('api/v1/bookings/')
  Future<BookingModel> createBooking({
    @Body() required BookingCreateRequest bookingData,
  });

  /// Update a booking
  /// 
  /// Can update:
  /// - event_date
  /// - start_time
  /// - end_time
  /// - guest_count
  /// - phone_number
  /// - notes
  /// - services
  @PUT('api/v1/bookings/{id}/')
  Future<BookingModel> updateBooking({
    @Path('id') required String id,
    @Body() required Map<String, dynamic> bookingData,
  });

  /// Partially update a booking
  @PATCH('api/v1/bookings/{id}/')
  Future<BookingModel> patchBooking({
    @Path('id') required String id,
    @Body() required Map<String, dynamic> bookingData,
  });

  /// Cancel a booking
  /// 
  /// Only the booking owner or admin can cancel
  @POST('api/v1/bookings/{id}/cancel/')
  Future<BookingModel> cancelBooking(@Path('id') String id);

  /// Approve a booking (for hall owners/admins)
  @POST('api/v1/bookings/{id}/approve/')
  Future<BookingModel> approveBooking(@Path('id') String id);

  /// Delete a booking (for admin only)
  @DELETE('api/v1/bookings/{id}/')
  Future<void> deleteBooking(@Path('id') String id);
}

/// Request model for creating a booking
class BookingCreateRequest {
  final String hallId;
  final String eventDate;
  final int guestCount;
  final String phoneNumber;
  final String? startTime;
  final String? endTime;
  final String? notes;
  final List<String>? services;

  BookingCreateRequest({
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
      'hall': hallId,
      'event_date': eventDate,
      'guest_count': guestCount,
      'phone_number': phoneNumber,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (notes != null) 'notes': notes,
      if (services != null) 'services': services,
    };
  }
}
