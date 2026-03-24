import 'package:equatable/equatable.dart';

/// Category model representing wedding hall categories
/// Used to group halls by type (castle, garden, palace, etc.)
/// 
/// **Fields:**
/// - `id`: Unique category identifier (read-only)
/// - `name`: Category name (e.g., "Qal'a", "Bog'", "Saroy")
/// - `icon`: Icon name for UI display (e.g., 'castle', 'garden')
class CategoryModel extends Equatable {
  final int id;
  final String name;
  final String? icon;

  const CategoryModel({
    required this.id,
    required this.name,
    this.icon,
  });

  /// Get icon data based on icon name
  String get iconData {
    switch (icon?.toLowerCase()) {
      case 'castle':
        return '🏰';
      case 'garden':
        return '🌳';
      case 'palace':
        return '🏛️';
      case 'hotel':
        return '🏨';
      case 'restaurant':
        return '🍽️';
      case 'outdoor':
        return '⛺';
      default:
        return '🏠';
    }
  }

  /// Create CategoryModel from JSON
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      icon: json['icon'] as String?,
    );
  }

  /// Convert CategoryModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }

  /// Create a copy with updated fields
  CategoryModel copyWith({
    int? id,
    String? name,
    String? icon,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
    );
  }

  @override
  List<Object?> get props => [id, name, icon];
}
