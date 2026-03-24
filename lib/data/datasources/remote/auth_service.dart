import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/auth_models.dart';
import '../../models/user_model.dart';
import '../../models/token_response.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio, {String baseUrl}) = _AuthService;

  @POST('api/v1/accounts/login/')
  Future<TokenResponse> login({
    @Field('username') String? username,
    @Field('password') String? password,
  });

  // FIX: RegisterRequest → RegisterModel (which exists in auth_models.dart)
  // Also changed to @Body with Map to avoid generated code issues
  @POST('api/v1/accounts/register/')
  Future<UserModel> register({
    @Body() RegisterModel? userData,
  });

  @POST('api/token/refresh/')
  Future<TokenResponse> refreshToken({
    @Field('refresh') String? refreshToken,
  });

  @POST('api/token/')
  Future<TokenResponse> obtainToken({
    @Field('username') String? username,
    @Field('password') String? password,
  });

  @POST('api/v1/accounts/logout/')
  Future<void> logout();
}
