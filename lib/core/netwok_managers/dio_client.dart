import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/config/app_config.dart';
import 'package:flutter_clean_architecture/core/netwok_managers/dio_retry_mechanism.dart';
import 'dio_interceptor.dart';
import 'package:connectivity_plus/connectivity_plus.dart';


class DioClient {
  Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig().environment.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {"Content-Type": "application/json"},
        // validateStatus: (status) => true,
      ),
    );

    _setupInterceptors(dio);
    return dio;
  }

  void _setupInterceptors(Dio dio) {
    dio.interceptors.clear();

    dio.interceptors.add(
      DioInterceptor(
        dioRetryMechanism: DioRetryMechanism(dio: dio, connectivity: Connectivity()),
      ),
    );
  }
}
