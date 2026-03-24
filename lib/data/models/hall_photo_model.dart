import 'package:equatable/equatable.dart';

/// HallPhoto model representing photos of wedding halls
/// Contains image URLs and metadata for gallery display
/// 
/// **Fields:**
/// - `id`: Unique photo identifier (read-only)
/// - `image`: Full image URL
/// - `isMain`: Whether this is the main/cover photo
/// - `caption`: Optional photo description
/// - `uploadedAt`: Upload timestamp (read-only)
class HallPhotoModel extends Equatable {
  final int id;
  final String image;
  final bool isMain;
  final String? caption;
  final DateTime? uploadedAt;

  const HallPhotoModel({
    required this.id,
    required this.image,
    this.isMain = false,
    this.caption,
    this.uploadedAt,
  });

  /// Get thumbnail URL (if backend supports it)
  String? get thumbnailUrl {
    // Backend may provide separate thumbnail, otherwise use same URL
    return image;
  }

  /// Create HallPhotoModel from JSON
  factory HallPhotoModel.fromJson(Map<String, dynamic> json) {
    return HallPhotoModel(
      id: json['id'] as int,
      image: json['image'] as String,
      isMain: json['is_main'] as bool? ?? false,
      caption: json['caption'] as String?,
      uploadedAt: json['uploaded_at'] != null
          ? DateTime.parse(json['uploaded_at'] as String)
          : null,
    );
  }

  /// Convert HallPhotoModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'is_main': isMain,
      'caption': caption,
      'uploaded_at': uploadedAt?.toIso8601String(),
    };
  }

  /// Create a copy with updated fields
  HallPhotoModel copyWith({
    int? id,
    String? image,
    bool? isMain,
    String? caption,
    DateTime? uploadedAt,
  }) {
    return HallPhotoModel(
      id: id ?? this.id,
      image: image ?? this.image,
      isMain: isMain ?? this.isMain,
      caption: caption ?? this.caption,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  @override
  List<Object?> get props => [id, image, isMain, caption, uploadedAt];
}
