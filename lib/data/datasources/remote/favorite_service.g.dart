// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _FavoriteService implements FavoriteService {
  _FavoriteService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<PaginatedResponse<FavoriteModel>> getFavorites({
    int? page,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': page,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PaginatedResponse<FavoriteModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/favorites/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = PaginatedResponse<FavoriteModel>.fromJson(
      _result.data!,
      (json) => FavoriteModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<bool> checkFavorite({
    required String hallId,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'hall': hallId,
    };
    final _result = await _dio.fetch<dynamic>(
      _setStreamType<bool>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/favorites/check/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    return _result.data as bool;
  }

  @override
  Future<FavoriteModel> addFavorite({
    required String hallId,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'hall': hallId,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<FavoriteModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/favorites/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = FavoriteModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> removeFavorite(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'DELETE',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/favorites/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<FavoriteToggleResult> toggleFavorite({
    required String hallId,
  }) async {
    // First check if already a favorite
    try {
      final isFavorite = await checkFavorite(hallId: hallId);
      if (isFavorite) {
        // Find and remove the favorite
        final favorites = await getFavorites();
        final existing = favorites.results.firstWhere(
          (f) => f.hallId == hallId,
          orElse: () => throw Exception('Not found'),
        );
        await removeFavorite(existing.id.toString());
        return FavoriteToggleResult(isFavorite: false);
      } else {
        final favorite = await addFavorite(hallId: hallId);
        return FavoriteToggleResult(isFavorite: true, favorite: favorite);
      }
    } catch (e) {
      // If check fails, try to add
      final favorite = await addFavorite(hallId: hallId);
      return FavoriteToggleResult(isFavorite: true, favorite: favorite);
    }
  }

  @override
  Future<FavoriteModel> getFavoriteById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<FavoriteModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/favorites/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = FavoriteModel.fromJson(_result.data!);
    return value;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.isEmpty) {
      return dioBaseUrl;
    }

    return baseUrl;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T == dynamic) {
      requestOptions.responseType = ResponseType.json;
      return requestOptions;
    }

    return requestOptions;
  }
}
