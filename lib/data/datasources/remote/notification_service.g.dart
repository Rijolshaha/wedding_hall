// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _NotificationService implements NotificationService {
  _NotificationService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<PaginatedResponse<NotificationModel>> getNotifications({
    int? page,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': page,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PaginatedResponse<NotificationModel>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = PaginatedResponse<NotificationModel>.fromJson(
      _result.data!,
      (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
    );
    return value;
  }

  @override
  Future<NotificationModel> getNotificationById(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<NotificationModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/${id}/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = NotificationModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> markAsRead(String id) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/${id}/mark_read/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<void> markAllAsRead() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/mark_all_read/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<int> getUnreadCount() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<dynamic>(
      _setStreamType<int>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/unread_count/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    return _result.data as int;
  }

  @override
  Future<void> deleteNotification(String id) async {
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
              'api/v1/notifications/${id}/',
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
  Future<Map<String, dynamic>> getNotificationSettings() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/settings/',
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

  @override
  Future<Map<String, dynamic>> updateNotificationSettings({
    required Map<String, dynamic> settings,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...settings,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<Map<String, dynamic>>(
        Options(
          method: 'PATCH',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/notifications/settings/',
              queryParameters: _queryParameters,
              data: _data,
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
