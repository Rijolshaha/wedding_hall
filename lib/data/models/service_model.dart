import 'package:equatable/equatable.dart';

/// Service model representing additional services offered by halls
/// Examples: catering, decoration, photography, music, etc.
/// 
/// **Fields:**
/// - `id`: Unique service identifier (read-only)
/// - `name`: Service name (e.g., "Ovqatlanish", "Dekoratsiya")
/// - `description`: Detailed service description
/// - `price`: Service price in UZS
/// - `isIncluded`: Whether service is included in base price
class ServiceModel extends Equatable {
  final int id;
  final String name;
  final String? description;
  final double? price;
  final bool isIncluded;

  const ServiceModel({
    required this.id,
    required this.name,
    this.description,
    this.price,
    this.isIncluded = false,
  });

  /// Get formatted price string
  String get formattedPrice {
    if (isIncluded) return 'Kiritilgan';
    if (price == null) return 'Narx belgilanmagan';
    return '${price!.toStringAsFixed(0)} so\'m';
  }

  /// Create ServiceModel from JSON
  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      price: json['price'] != null
          ? double.tryParse(json['price'].toString())
          : null,
      isIncluded: json['is_included'] as bool? ?? false,
    );
  }

  /// Convert ServiceModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price?.toString(),
      'is_included': isIncluded,
    };
  }

  /// Create a copy with updated fields
  ServiceModel copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    bool? isIncluded,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      isIncluded: isIncluded ?? this.isIncluded,
    );
  }

  @override
  List<Object?> get props => [id, name, description, price, isIncluded];
}
