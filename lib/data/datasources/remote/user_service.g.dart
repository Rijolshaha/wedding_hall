// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_primitives_for_map_keys

class _UserService implements UserService {
  _UserService(
    this._dio, {
    this.baseUrl,
  });

  final Dio _dio;

  String? baseUrl;

  @override
  Future<UserModel> getProfile() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UserModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/me/',
              queryParameters: _queryParameters,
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
  Future<UserModel> updateProfile({
    required Map<String, dynamic> data,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...data,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UserModel>(
        Options(
          method: 'PUT',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/me/',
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
  Future<UserModel> patchProfile({
    required Map<String, dynamic> data,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...data,
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UserModel>(
        Options(
          method: 'PATCH',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/me/',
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
  Future<ProfileModel> getExtendedProfile() async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileModel>(
        Options(
          method: 'GET',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/profile/',
              queryParameters: _queryParameters,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = ProfileModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileModel> updateExtendedProfile({
    required ProfileUpdateRequest profileData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...profileData.toJson(),
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileModel>(
        Options(
          method: 'PUT',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/profile/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = ProfileModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileModel> patchExtendedProfile({
    required ProfileUpdateRequest profileData,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      ...profileData.toJson(),
    };
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileModel>(
        Options(
          method: 'PATCH',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/profile/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = ProfileModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ProfileModel> uploadAvatar({
    required MultipartFile file,
    String? fileName,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{
      if (fileName != null) r'file_name': fileName,
    };
    final _data = FormData();
    _data.files.add(MapEntry('file', file));
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ProfileModel>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/profile/upload_avatar/',
              queryParameters: _queryParameters,
              data: _data,
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
    final value = ProfileModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> deleteAvatar() async {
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
              'api/v1/accounts/profile/delete_avatar/',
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
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'current_password': currentPassword,
      r'new_password': newPassword,
    };
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/change_password/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<void> requestPasswordReset({
    required String email,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'email': email,
    };
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/password_reset/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<void> confirmPasswordReset({
    required String uid,
    required String token,
    required String newPassword,
  }) async {
    const _extra = <String, dynamic>{};
    final _queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{
      r'uid': uid,
      r'token': token,
      r'new_password': newPassword,
    };
    await _dio.fetch<void>(
      _setStreamType<void>(
        Options(
          method: 'POST',
          headers: <String, dynamic>{},
          extra: _extra,
        )
            .compose(
              _dio.options,
              'api/v1/accounts/password_reset_confirm/',
              queryParameters: _queryParameters,
              data: _FormData.fromMap(_data),
            )
            .copyWith(baseUrl: _combineBaseUrls(
              _dio.options.baseUrl,
              baseUrl,
            )),
        ),
    );
  }

  @override
  Future<void> deleteAccount() async {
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
              'api/v1/accounts/me/delete/',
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
