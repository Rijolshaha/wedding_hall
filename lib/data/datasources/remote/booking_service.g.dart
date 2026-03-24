// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _BookingService implements BookingService {
  _BookingService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<PaginatedResponse<BookingModel>> getBookings({
    int? page,
    String? status,
    String? search,
    String? ordering,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': page,
      if (status != null) r'status': status,
      if (search != null) r'search': search,
      if (ordering != null) r'ordering': ordering,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PaginatedResponse<BookingModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = PaginatedResponse<BookingModel>.fromJson(
      _result.data!,
      (json) => BookingModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<BookingModel> getBookingById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BookingModel> createBooking({
    required BookingCreateRequest bookingData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...bookingData.toJson(),
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BookingModel> updateBooking({
    required String id,
    required Map<String, dynamic> bookingData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...bookingData,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'PUT',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/${id}/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BookingModel> patchBooking({
    required String id,
    required Map<String, dynamic> bookingData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...bookingData,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'PATCH',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/${id}/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BookingModel> cancelBooking(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/${id}/cancel/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<BookingModel> approveBooking(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<BookingModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/bookings/${id}/approve/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = BookingModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteBooking(String id) async {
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
              'api/v1/bookings/${id}/',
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
