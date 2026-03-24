import 'package:equatable/equatable.dart';
import 'category_model.dart';
import 'hall_photo_model.dart';
import 'service_model.dart';
import 'user_model.dart';

/// Hall status enum for active/inactive/pending states
enum HallStatus { active, inactive, pending }

/// Hall model representing wedding hall/venue details
/// Contains comprehensive information for displaying and booking halls
/// 
/// **Fields:**
/// - `id`: Unique hall identifier (read-only)
/// - `name`: Hall name
/// - `description`: Detailed description
/// - `category`: Hall category (castle, garden, palace, etc.)
/// - `capacity`: Maximum guest capacity
/// - `pricePerSeat`: Price per seat in UZS
/// - `address`: Physical address
/// - `phone`: Contact phone number
/// - `latitude/longitude`: GPS coordinates for maps
/// - `status`: Hall status (active/inactive/pending)
/// - `avgRating`: Average rating (read-only)
/// - `totalRatings`: Number of ratings (read-only)
/// - `photos`: List of hall photos (read-only)
/// - `services`: List of additional services (read-only)
/// - `owner`: Hall owner information (read-only)
/// - `createdAt/updatedAt`: Timestamps (read-only)
class HallModel extends Equatable {
  final int id;
  final String name;
  final String? description;
  final CategoryModel? category;
  final int? capacity;
  final double? pricePerSeat;
  final String? address;
  final String? phone;
  final double? latitude;
  final double? longitude;
  final HallStatus? status;
  final double? avgRating;
  final int? totalRatings;
  final List<HallPhotoModel>? photos;
  final List<ServiceModel>? services;
  final UserModel? owner;
  final String? mainPhoto;
  final String? categoryName;
  final String? ownerName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HallModel({
    required this.id,
    required this.name,
    this.description,
    this.category,
    this.capacity,
    this.pricePerSeat,
    this.address,
    this.phone,
    this.latitude,
    this.longitude,
    this.status,
    this.avgRating,
    this.totalRatings,
    this.photos,
    this.services,
    this.owner,
    this.mainPhoto,
    this.categoryName,
    this.ownerName,
    this.createdAt,
    this.updatedAt,
  });

  /// Get formatted price per seat
  String get formattedPricePerSeat {
    if (pricePerSeat == null) return 'Narx belgilanmagan';
    return '${pricePerSeat!.toStringAsFixed(0)} so\'m';
  }

  /// Calculate estimated total price for given guest count
  double? calculateTotalPrice(int guestCount) {
    if (pricePerSeat == null) return null;
    return pricePerSeat! * guestCount;
  }

  /// Get main photo URL
  String? get primaryPhotoUrl {
    if (mainPhoto != null) return mainPhoto;
    if (photos != null && photos!.isNotEmpty) {
      final mainPhotoItem = photos!.firstWhere(
        (p) => p.isMain,
        orElse: () => photos!.first,
      );
      return mainPhotoItem.image;
    }
    return null;
  }

  /// Get display category name
  String get displayCategory {
    return category?.name ?? categoryName ?? 'Kategoriya';
  }

  /// Get display owner name
  String get displayOwner {
    return owner?.fullName ?? ownerName ?? 'Egasiz';
  }

  /// Check if hall has location
  bool get hasLocation => latitude != null && longitude != null;

  /// Get status text in Uzbek
  String get statusText {
    switch (status) {
      case HallStatus.active:
        return 'Faol';
      case HallStatus.inactive:
        return 'Nofaol';
      case HallStatus.pending:
        return 'Kutilmoqda';
      default:
        return 'Noma\'lum';
    }
  }

  /// Get rating display text
  String get ratingDisplay {
    if (avgRating == null || totalRatings == null) return '0 (0)';
    return '${avgRating!.toStringAsFixed(1)} ($totalRatings)';
  }

  /// Create HallModel from JSON (HallDetail)
  factory HallModel.fromDetailJson(Map<String, dynamic> json) {
    return HallModel(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      capacity: json['capacity'] as int?,
      pricePerSeat: json['price_per_seat'] != null
          ? double.tryParse(json['price_per_seat'].toString())
          : null,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      status: _parseStatus(json['status'] as String?),
      avgRating: (json['avg_rating'] as num?)?.toDouble(),
      totalRatings: json['total_ratings'] as int?,
      photos: (json['photos'] as List<dynamic>?)
          ?.map((e) => HallPhotoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      owner: json['owner'] != null
          ? UserModel.fromJson(json['owner'] as Map<String, dynamic>)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  /// Create HallModel from JSON (HallList)
  factory HallModel.fromListJson(Map<String, dynamic> json) {
    return HallModel(
      id: json['id'] as int,
      name: json['name'] as String,
      categoryName: json['category_name'] as String?,
      capacity: json['capacity'] as int?,
      pricePerSeat: json['price_per_seat'] != null
          ? double.tryParse(json['price_per_seat'].toString())
          : null,
      address: json['address'] as String?,
      status: _parseStatus(json['status'] as String?),
      avgRating: (json['avg_rating'] as num?)?.toDouble(),
      totalRatings: json['total_ratings'] as int?,
      mainPhoto: json['main_photo'] as String?,
      ownerName: json['owner_name'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  /// Create HallModel from JSON (auto-detect type)
  factory HallModel.fromJson(Map<String, dynamic> json) {
    // Detect if it's a detail or list response
    if (json.containsKey('photos') || json.containsKey('services')) {
      return HallModel.fromDetailJson(json);
    }
    return HallModel.fromListJson(json);
  }

  /// Convert HallModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category?.id,
      'capacity': capacity,
      'price_per_seat': pricePerSeat?.toString(),
      'address': address,
      'phone': phone,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  /// Parse status string to enum
  static HallStatus? _parseStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'active':
        return HallStatus.active;
      case 'inactive':
        return HallStatus.inactive;
      case 'pending':
        return HallStatus.pending;
      default:
        return null;
    }
  }

  /// Create a copy with updated fields
  HallModel copyWith({
    int? id,
    String? name,
    String? description,
    CategoryModel? category,
    int? capacity,
    double? pricePerSeat,
    String? address,
    String? phone,
    double? latitude,
    double? longitude,
    HallStatus? status,
    double? avgRating,
    int? totalRatings,
    List<HallPhotoModel>? photos,
    List<ServiceModel>? services,
    UserModel? owner,
    String? mainPhoto,
    String? categoryName,
    String? ownerName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HallModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      capacity: capacity ?? this.capacity,
      pricePerSeat: pricePerSeat ?? this.pricePerSeat,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      avgRating: avgRating ?? this.avgRating,
      totalRatings: totalRatings ?? this.totalRatings,
      photos: photos ?? this.photos,
      services: services ?? this.services,
      owner: owner ?? this.owner,
      mainPhoto: mainPhoto ?? this.mainPhoto,
      categoryName: categoryName ?? this.categoryName,
      ownerName: ownerName ?? this.ownerName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        category,
        capacity,
        pricePerSeat,
        address,
        phone,
        latitude,
        longitude,
        status,
        avgRating,
        totalRatings,
        photos,
        services,
        owner,
        mainPhoto,
        categoryName,
        ownerName,
        createdAt,
        updatedAt,
      ];
}
