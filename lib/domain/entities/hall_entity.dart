import 'package:equatable/equatable.dart';

/// Hall entity representing core business data for a wedding hall
/// This is the domain layer representation (cleaner than the model)
class HallEntity extends Equatable {
  final int id;
  final String name;
  final String? description;
  final String? categoryName;
  final int? capacity;
  final double? pricePerSeat;
  final String? address;
  final String? phone;
  final String? mainPhoto;
  final String? ownerName;
  final double? avgRating;
  final int? totalRatings;
  final String? status;

  const HallEntity({
    required this.id,
    required this.name,
    this.description,
    this.categoryName,
    this.capacity,
    this.pricePerSeat,
    this.address,
    this.phone,
    this.mainPhoto,
    this.ownerName,
    this.avgRating,
    this.totalRatings,
    this.status,
  });

  /// Calculate estimated total price
  double? calculateTotalPrice(int guestCount) {
    if (pricePerSeat == null) return null;
    return pricePerSeat! * guestCount;
  }

  /// Check if hall is active
  bool get isActive => status == 'active';

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        categoryName,
        capacity,
        pricePerSeat,
        address,
        phone,
        mainPhoto,
        ownerName,
        avgRating,
        totalRatings,
        status,
      ];
}
