import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/config/app_config.dart';
import '../utiles/app_logger.dart';
import '../utiles/helper_function.dart';

class DioClient {
  // ---------- Default Headers ----------
  Future<Map<String, dynamic>> _defaultHeaders() async {
    final token =
        "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJhOTNhYTYzNTlkNDQwYjM0YjZmMDQzNTBkNmYxYjlkZSIsIm5iZiI6MTc1OTIyMjU2My4yNzQsInN1YiI6IjY4ZGI5YjIzNTJhZjVlMzA3M2UxZDI4NSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.uhonUTq8W6wUxsr5ZYI38tgRC7u6CgmVr6gB0SPgw4w";

    final header = {"Content-Type": "application/json", "Accept": "application/json"};
    if (token != null && token.isNotEmpty) {
      header["Authorization"] = "Bearer $token";
    }
    return header;
  }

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
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Always override with latest default headers
          final headers = await _defaultHeaders();
          options.headers.addAll(headers);
          HelperFunction().printCurl(
            url: options.uri.toString(),
            method: options.method,
            headers: options.headers,
            body: options.data,
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.i("RESPONSE → ${response.statusCode}");
          AppLogger.i("DATA → ${response.data}");
          // if (response.statusCode == 401) _handleSessionExpired();
          return handler.next(response);
        },
        onError: (DioException error, handler) {
          AppLogger.e("ERROR: ${error.message}");

          HelperFunction().printCurl(
            url: error.requestOptions.uri.toString(),
            method: error.requestOptions.method,
            headers: error.requestOptions.headers,
            body: error.requestOptions.data,
          );

          return handler.reject(error);
        },
      ),
    );
  }
}
