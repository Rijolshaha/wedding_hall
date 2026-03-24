// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _AuthService implements AuthService {
  _AuthService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<TokenResponse> login({
    required String username,
    required String password,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'username': username,
      r'password': password,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<TokenResponse>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/login/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = TokenResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UserModel> register({
    required RegisterRequest userData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...userData.toJson(),
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UserModel>(
        Options(
          method: 'POST',
          headers: _headers,
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/register/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = UserModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<TokenResponse> refreshToken({
    required String refreshToken,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'refresh': refreshToken,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<TokenResponse>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/token/refresh/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = TokenResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<TokenResponse> obtainToken({
    required String username,
    required String password,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'username': username,
      r'password': password,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<TokenResponse>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/token/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = TokenResponse.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> logout() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: _headers,
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/logout/',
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
