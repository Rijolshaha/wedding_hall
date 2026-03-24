import '../models/hall_model.dart';
import '../models/category_model.dart';
import '../models/paginated_response.dart';
import '../models/comment_model.dart';

/// Unified hall repository interface for BLoC layer
/// FIX #3: Merged domain and data HallRepository into one consistent interface
abstract class HallRepository {
  /// Get paginated list of halls with optional filters
  Future<PaginatedResponse<HallModel>> getHalls({
    int page = 1,
    int? category,
    String? search,
    String? sortBy,
    String? sortOrder,
  });

  /// Get hall details by ID
  Future<HallModel> getHallDetail(int id);

  /// Get all categories
  Future<List<CategoryModel>> getCategories();

  /// Get booked dates for a hall (all time)
  Future<List<DateTime>> getAvailability(int hallId, int month, int year);

  /// Get comments/reviews for a hall
  Future<List<CommentModel>> getComments(int hallId);
}
