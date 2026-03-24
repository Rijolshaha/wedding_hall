import 'package:equatable/equatable.dart';

/// Booking entity representing core business data for a booking
/// This is the domain layer representation
class BookingEntity extends Equatable {
  final int id;
  final int? userId;
  final String? userName;
  final int? hallId;
  final String? hallName;
  final DateTime? eventDate;
  final int? guestCount;
  final double? totalPrice;
  final String? status;
  final String? notes;
  final DateTime? createdAt;

  const BookingEntity({
    required this.id,
    this.userId,
    this.userName,
    this.hallId,
    this.hallName,
    this.eventDate,
    this.guestCount,
    this.totalPrice,
    this.status,
    this.notes,
    this.createdAt,
  });

  /// Check if booking is pending
  bool get isPending => status == 'pending';

  /// Check if booking is confirmed
  bool get isConfirmed => status == 'confirmed';

  /// Check if booking is cancelled
  bool get isCancelled => status == 'cancelled';

  @override
  List<Object?> get props => [
        id,
        userId,
        userName,
        hallId,
        hallName,
        eventDate,
        guestCount,
        totalPrice,
        status,
        notes,
        createdAt,
      ];
}
