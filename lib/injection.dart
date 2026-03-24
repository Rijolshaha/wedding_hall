import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/dio_client.dart';
import 'data/datasources/remote/auth_service.dart';
import 'data/datasources/remote/booking_service.dart';
import 'data/datasources/remote/favorite_service.dart';
import 'data/datasources/remote/hall_service.dart';
import 'data/datasources/remote/notification_service.dart';
import 'data/datasources/remote/review_service.dart';
import 'data/datasources/remote/user_service.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/booking_repository_impl.dart';
import 'data/repositories/favorite_repository_impl.dart';
import 'data/repositories/hall_repository_impl.dart';
import 'data/repositories/notification_repository_impl.dart';
import 'data/repositories/review_repository_impl.dart';
import 'data/repositories/user_repository_impl.dart';
import 'data/services/storage_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/booking_repository.dart';
import 'data/repositories/favorite_repository.dart';
import 'data/repositories/hall_repository.dart';
import 'data/repositories/notification_repository.dart';
import 'data/repositories/review_repository.dart';
import 'data/repositories/user_repository.dart';

final GetIt getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  final dioClient = DioClient();
  getIt.registerSingleton<DioClient>(dioClient);
  getIt.registerSingleton<Dio>(dioClient.dio);

  final storageService = StorageServiceImpl();
  await storageService.init();
  getIt.registerSingleton<StorageService>(storageService);

  final accessToken = storageService.getAccessToken();
  final refreshToken = storageService.getRefreshToken();
  if (accessToken != null && refreshToken != null) {
    dioClient.setAuthTokens(
        accessToken: accessToken, refreshToken: refreshToken);
  }

  // Services
  getIt.registerLazySingleton<AuthService>(
      () => AuthService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<HallService>(
      () => HallService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<BookingService>(
      () => BookingService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<ReviewService>(
      () => ReviewService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<NotificationService>(
      () => NotificationService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<FavoriteService>(
      () => FavoriteService(getIt<Dio>(), baseUrl: kBaseUrl));
  getIt.registerLazySingleton<UserService>(
      () => UserService(getIt<Dio>(), baseUrl: kBaseUrl));

  // Repositories — register HallRepository first (BookingRepositoryImpl depends on it)
  getIt.registerLazySingleton<HallRepository>(
      () => HallRepositoryImpl(getIt<HallService>()));

  getIt.registerLazySingleton<AuthRepository>(() =>
      AuthRepositoryImpl(getIt<AuthService>(), getIt<StorageService>()));

  getIt.registerLazySingleton<BookingRepository>(() => BookingRepositoryImpl(
        getIt<BookingService>(),
        hallRepository: getIt<HallRepository>(),
      ));

  getIt.registerLazySingleton<ReviewRepository>(
      () => ReviewRepositoryImpl(getIt<ReviewService>()));

  getIt.registerLazySingleton<NotificationRepository>(
      () => NotificationRepositoryImpl(getIt<NotificationService>()));

  getIt.registerLazySingleton<FavoriteRepository>(
      () => FavoriteRepositoryImpl(getIt<FavoriteService>()));

  getIt.registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(getIt<UserService>()));
}

Future<void> resetDependencies() async {
  await getIt.reset();
}
