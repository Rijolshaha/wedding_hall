// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _ReviewService implements ReviewService {
  _ReviewService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<List<RatingModel>> getRatings({
    required String hallId,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'hall': hallId,
    };
    final _result = await _dio.fetch<List<dynamic>>(
      _setStreamType<List<RatingModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/ratings/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    var value = _result.data!
        .map((dynamic e) =>
            RatingModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return value;
  }

  @override
  Future<RatingModel> getRatingById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<RatingModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/ratings/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = RatingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<RatingModel> addRating({
    required String hallId,
    required int score,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'hall': hallId,
      r'score': score,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<RatingModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/ratings/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = RatingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteRating(String id) async {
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
              'api/v1/reviews/ratings/${id}/',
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
  Future<PaginatedResponse<CommentModel>> getComments({
    required String hallId,
    int? page,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'hall': hallId,
      if (page != null) r'page': page,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PaginatedResponse<CommentModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/comments/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = PaginatedResponse<CommentModel>.fromJson(
      _result.data!,
      (json) => CommentModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<CommentModel> getCommentById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CommentModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/comments/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = CommentModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CommentModel> addComment({
    required String hallId,
    required String text,
    String? parentId,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'hall': hallId,
      r'text': text,
      if (parentId != null) r'parent': parentId,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CommentModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/comments/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = CommentModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CommentModel> updateComment({
    required String id,
    required String text,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'text': text,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CommentModel>(
        Options(
          method: 'PATCH',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/comments/${id}/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = CommentModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteComment(String id) async {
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
              'api/v1/reviews/comments/${id}/',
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
  Future<Map<String, dynamic>> getAverageRating({
    required String hallId,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'hall': hallId,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/reviews/ratings/average/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    return _result.data!;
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
