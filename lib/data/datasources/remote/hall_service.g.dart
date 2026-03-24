// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hall_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _HallService implements HallService {
  _HallService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<PaginatedResponse<HallModel>> getHalls({
    int? page,
    String? category,
    String? search,
    int? minCapacity,
    double? maxPrice,
    String? address,
    String? ordering,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': page,
      if (category != null) r'category': category,
      if (search != null) r'search': search,
      if (minCapacity != null) r'min_capacity': minCapacity,
      if (maxPrice != null) r'max_price': maxPrice,
      if (address != null) r'address': address,
      if (ordering != null) r'ordering': ordering,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PaginatedResponse<HallModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = PaginatedResponse<HallModel>.fromJson(
      _result.data!,
      (json) => HallModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<HallModel> getHallById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<HallModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = HallModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<List<dynamic>>(
      _setStreamType<List<CategoryModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/categories/',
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
            CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return value;
  }

  @override
  Future<CategoryModel> getCategoryById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CategoryModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/categories/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = CategoryModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<List<String>> getHallAvailability({
    required String hallId,
    required int month,
    required int year,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'month': month,
      r'year': year,
    };
    final _result = await _dio.fetch<List<dynamic>>(
      _setStreamType<List<String>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${hallId}/availability/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    var value = _result.data!.map((dynamic e) => e as String).toList();
    return value;
  }

  @override
  Future<List<String>> getUnavailableDates(String hallId) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<List<dynamic>>(
      _setStreamType<List<String>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${hallId}/unavailable_dates/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    var value = _result.data!.map((dynamic e) => e as String).toList();
    return value;
  }

  @override
  Future<HallModel> uploadPhotos({
    required String hallId,
    required List<MultipartFile> photos,
    bool is360 = false,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      r'is_360': is360,
    };
    final _data = FormData();
    for (final _file in photos) {
      _data.files.add(MapEntry('photos', _file));
    }
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<HallModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${hallId}/upload_photos/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = HallModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ServiceModel> addService({
    required String hallId,
    required Map<String, dynamic> serviceData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...serviceData,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ServiceModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${hallId}/add_service/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = ServiceModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<HallModel> createHall({
    required Map<String, dynamic> hallData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...hallData,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<HallModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = HallModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<HallModel> updateHall({
    required String id,
    required Map<String, dynamic> hallData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...hallData,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<HallModel>(
        Options(
          method: 'PUT',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/halls/${id}/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = HallModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteHall(String id) async {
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
              'api/v1/halls/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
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
