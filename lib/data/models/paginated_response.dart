import 'package:equatable/equatable.dart';

/// PaginatedResponse model for handling paginated API responses
/// Generic class that works with any model type
/// 
/// **Fields:**
/// - `count`: Total number of items across all pages
/// - `next`: URL to next page (null if no more pages)
/// - `previous`: URL to previous page (null if on first page)
/// - `results`: List of items for current page
class PaginatedResponse<T> extends Equatable {
  final int count;
  final String? next;
  final String? previous;
  final List<T> results;

  const PaginatedResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  /// Check if there is a next page
  bool get hasNextPage => next != null;

  /// Check if there is a previous page
  bool get hasPreviousPage => previous != null;

  /// Check if there are multiple pages
  bool get isPaginated => count > results.length;

  /// Alias for results (used by BLoC layer)
  List<T> get data => results;

  /// Get current page number (estimated)
  int get currentPage {
    if (previous == null) return 1;
    // Try to extract page number from previous URL
    final match = RegExp(r'page=(\d+)').firstMatch(previous!);
    if (match != null) {
      return int.tryParse(match.group(1) ?? '1') ?? 1;
    }
    return 1;
  }

  /// Get total number of pages (estimated)
  int get totalPages {
    if (results.isEmpty) return 0;
    return (count / results.length).ceil();
  }

  /// Create PaginatedResponse from JSON with type converter
  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse<T>(
      count: json['count'] as int? ?? 0,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => fromJsonT(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  /// Convert PaginatedResponse to JSON
  Map<String, dynamic> toJson(T Function(T) toJsonT) {
    return {
      'count': count,
      'next': next,
      'previous': previous,
      'results': results.map((e) => toJsonT(e)).toList(),
    };
  }

  /// Create an empty paginated response
  factory PaginatedResponse.empty() {
    return PaginatedResponse<T>(
      count: 0,
      results: [],
    );
  }

  /// Create a copy with updated fields
  PaginatedResponse<T> copyWith({
    int? count,
    String? next,
    String? previous,
    List<T>? results,
  }) {
    return PaginatedResponse<T>(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }

  @override
  List<Object?> get props => [count, next, previous, results];
}
