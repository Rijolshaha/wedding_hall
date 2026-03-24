import '../../data/models/models.dart';
import '../repositories/hall_repository.dart';

/// Use case for getting paginated list of halls
class GetHallsUseCase {
  final HallRepository repository;

  GetHallsUseCase(this.repository);

  Future<PaginatedResponse<HallModel>> call({
    int page = 1,
    int pageSize = 20,
    String? search,
    String? category,
    String? address,
    String? ordering,
  }) async {
    return repository.getHalls(
      page: page,
      pageSize: pageSize,
      search: search,
      category: category,
      address: address,
      ordering: ordering,
    );
  }
}

/// Use case for getting hall details
class GetHallDetailUseCase {
  final HallRepository repository;

  GetHallDetailUseCase(this.repository);

  Future<HallModel> call(int hallId) async {
    return repository.getHallById(hallId);
  }
}

/// Use case for getting categories
class GetCategoriesUseCase {
  final HallRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategoryModel>> call() async {
    return repository.getCategories();
  }
}

/// Use case for searching halls
class SearchHallsUseCase {
  final HallRepository repository;

  SearchHallsUseCase(this.repository);

  Future<PaginatedResponse<HallModel>> call({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) async {
    return repository.searchHalls(
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }
}

/// Use case for getting favorite halls
class GetFavoritesUseCase {
  final HallRepository repository;

  GetFavoritesUseCase(this.repository);

  Future<PaginatedResponse<FavoriteModel>> call({
    int page = 1,
    int pageSize = 20,
  }) async {
    return repository.getFavorites(
      page: page,
      pageSize: pageSize,
    );
  }
}

/// Use case for adding hall to favorites
class AddFavoriteUseCase {
  final HallRepository repository;

  AddFavoriteUseCase(this.repository);

  Future<FavoriteModel> call(int hallId) async {
    return repository.addFavorite(hallId);
  }
}

/// Use case for removing hall from favorites
class RemoveFavoriteUseCase {
  final HallRepository repository;

  RemoveFavoriteUseCase(this.repository);

  Future<void> call(int hallId) async {
    return repository.removeFavorite(hallId);
  }
}

/// Use case for checking if hall is favorite
class CheckFavoriteUseCase {
  final HallRepository repository;

  CheckFavoriteUseCase(this.repository);

  Future<bool> call(int hallId) async {
    return repository.isFavorite(hallId);
  }
}

/// Use case for rating a hall
class RateHallUseCase {
  final HallRepository repository;

  RateHallUseCase(this.repository);

  Future<RatingModel> call({
    required int hallId,
    required int score,
  }) async {
    return repository.addRating(
      hallId: hallId,
      score: score,
    );
  }
}

/// Use case for getting hall comments
class GetCommentsUseCase {
  final HallRepository repository;

  GetCommentsUseCase(this.repository);

  Future<PaginatedResponse<CommentModel>> call({
    required int hallId,
    int page = 1,
    int pageSize = 20,
  }) async {
    return repository.getHallComments(
      hallId: hallId,
      page: page,
      pageSize: pageSize,
    );
  }
}

/// Use case for adding comment to a hall
class AddCommentUseCase {
  final HallRepository repository;

  AddCommentUseCase(this.repository);

  Future<CommentModel> call({
    required int hallId,
    required String text,
    int? parentId,
  }) async {
    return repository.addComment(
      hallId: hallId,
      text: text,
      parentId: parentId,
    );
  }
}
