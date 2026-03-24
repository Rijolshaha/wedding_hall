import 'package:equatable/equatable.dart';

/// Booking status enum
enum BookingStatus { pending, confirmed, cancelled }

/// Booking model representing wedding hall reservation/booking
/// FIX #4: Removed duplicate CreateBookingRequest class (now only in booking_repository.dart)
class BookingModel extends Equatable {
  final int id;
  final int? user;
  final String? userName;
  final int? hall;
  final String? hallName;
  final DateTime? eventDate;
  final int? guestCount;
  final double? totalPrice;
  final BookingStatus? status;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const BookingModel({
    required this.id,
    this.user,
    this.userName,
    this.hall,
    this.hallName,
    this.eventDate,
    this.guestCount,
    this.totalPrice,
    this.status,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  bool get isPending => status == BookingStatus.pending;
  bool get isConfirmed => status == BookingStatus.confirmed;
  bool get isCancelled => status == BookingStatus.cancelled;

  String get formattedTotalPrice {
    if (totalPrice == null) return 'Hisoblanmagan';
    return '${totalPrice!.toStringAsFixed(0)} so\'m';
  }

  String get statusText {
    switch (status) {
      case BookingStatus.pending:
        return 'Kutilmoqda';
      case BookingStatus.confirmed:
        return 'Tasdiqlangan';
      case BookingStatus.cancelled:
        return 'Bekor qilingan';
      default:
        return 'Noma\'lum';
    }
  }

  String get formattedEventDate {
    if (eventDate == null) return 'Sana belgilanmagan';
    return '${eventDate!.day}.${eventDate!.month.toString().padLeft(2, '0')}.${eventDate!.year}';
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as int,
      user: json['user'] as int?,
      userName: json['user_name'] as String?,
      hall: json['hall'] as int?,
      hallName: json['hall_name'] as String?,
      eventDate: json['event_date'] != null
          ? DateTime.parse(json['event_date'] as String)
          : null,
      guestCount: json['guest_count'] as int?,
      totalPrice: json['total_price'] != null
          ? double.tryParse(json['total_price'].toString())
          : null,
      status: _parseStatus(json['status'] as String?),
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hall': hall,
      'event_date': eventDate?.toIso8601String().split('T')[0],
      'guest_count': guestCount,
      'notes': notes,
    };
  }

  static BookingStatus _parseStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return BookingStatus.pending;
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }

  BookingModel copyWith({
    int? id,
    int? user,
    String? userName,
    int? hall,
    String? hallName,
    DateTime? eventDate,
    int? guestCount,
    double? totalPrice,
    BookingStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      user: user ?? this.user,
      userName: userName ?? this.userName,
      hall: hall ?? this.hall,
      hallName: hallName ?? this.hallName,
      eventDate: eventDate ?? this.eventDate,
      guestCount: guestCount ?? this.guestCount,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id, user, userName, hall, hallName, eventDate,
        guestCount, totalPrice, status, notes, createdAt, updatedAt,
      ];
}
