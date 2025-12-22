import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../netwok_managers/dio_container.dart';

final getIt = GetIt.instance;

void setupDI() {
  // getIt.registerLazySingleton<Dio>(() => DioClient.create());
}
