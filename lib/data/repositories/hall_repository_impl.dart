import 'package:dio/dio.dart';
import '../datasources/remote/hall_service.dart';
import '../models/hall_model.dart';
import '../models/category_model.dart';
import '../models/paginated_response.dart';
import '../models/comment_model.dart';
import 'hall_repository.dart';

/// Implementation of [HallRepository] — simplified, no Either/dartz
class HallRepositoryImpl implements HallRepository {
  final HallService _hallService;

  HallRepositoryImpl(this._hallService);

  @override
  Future<PaginatedResponse<HallModel>> getHalls({
    int page = 1,
    int? category,
    String? search,
    String? sortBy,
    String? sortOrder,
  }) async {
    String? ordering;
    if (sortBy != null) {
      ordering = sortOrder == 'desc' ? '-$sortBy' : sortBy;
    }
    return await _hallService.getHalls(
      page: page,
      category: category?.toString(),
      search: search,
      ordering: ordering,
    );
  }

  @override
  Future<HallModel> getHallDetail(int id) async {
    return await _hallService.getHallById(id.toString());
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    return await _hallService.getCategories();
  }

  @override
  Future<List<DateTime>> getAvailability(
    int hallId,
    int month,
    int year,
  ) async {
    final result = await _hallService.getHallAvailability(
      hallId: hallId.toString(),
      month: month,
      year: year,
    );
    return result.map((s) => DateTime.parse(s)).toList();
  }

  @override
  Future<List<CommentModel>> getComments(int hallId) async {
    // Hall service doesn't have a comments endpoint directly.
    // Return empty list — wire to ReviewService if needed.
    return [];
  }
}
