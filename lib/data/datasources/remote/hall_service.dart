import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/hall_model.dart';
import '../../models/category_model.dart';
import '../../models/paginated_response.dart';
import '../../models/service_model.dart';

part 'hall_service.g.dart';

@RestApi()
abstract class HallService {
  factory HallService(Dio dio, {String baseUrl}) = _HallService;

  @GET('api/v1/halls/')
  Future<PaginatedResponse<HallModel>> getHalls({
    @Query('page') int? page,
    @Query('category') String? category,
    @Query('search') String? search,
    @Query('min_capacity') int? minCapacity,
    @Query('max_price') double? maxPrice,
    @Query('address') String? address,
    @Query('ordering') String? ordering,
  });

  @GET('api/v1/halls/{id}/')
  Future<HallModel> getHallById(@Path('id') String id);

  @GET('api/v1/halls/categories/')
  Future<List<CategoryModel>> getCategories();

  @GET('api/v1/halls/categories/{id}/')
  Future<CategoryModel> getCategoryById(@Path('id') String id);

  @GET('api/v1/halls/{hallId}/availability/')
  Future<List<String>> getHallAvailability({
    @Path('hallId') String hallId,
    @Query('month') int? month,
    @Query('year') int? year,
  });

  // FIX: removed 'required' from @Path parameters (not allowed in Retrofit)
  @GET('api/v1/halls/{hallId}/unavailable_dates/')
  Future<List<String>> getUnavailableDates(@Path('hallId') String hallId);

  @MultiPart()
  @POST('api/v1/halls/{hallId}/upload_photos/')
  Future<HallModel> uploadPhotos({
    @Path('hallId') String hallId,
    @Part() List<MultipartFile>? photos,
    @Query('is_360') bool? is360,
  });

  @POST('api/v1/halls/{hallId}/add_service/')
  Future<ServiceModel> addService({
    @Path('hallId') String hallId,
    @Body() Map<String, dynamic>? serviceData,
  });

  @POST('api/v1/halls/')
  Future<HallModel> createHall({
    @Body() Map<String, dynamic>? hallData,
  });

  @PUT('api/v1/halls/{id}/')
  Future<HallModel> updateHall({
    @Path('id') String id,
    @Body() Map<String, dynamic>? hallData,
  });

  // FIX: removed 'required' from @Path parameter
  @DELETE('api/v1/halls/{id}/')
  Future<void> deleteHall(@Path('id') String id);
}
