import 'dart:io';
import 'package:dio/dio.dart';
import '../utiles/app_logger.dart';
import '../utiles/helper_function.dart';
import 'dio_retry_mechanism.dart';

class DioInterceptor implements Interceptor {
  final DioRetryMechanism dioRetryMechanism;

  DioInterceptor({required this.dioRetryMechanism});

  Future<Map<String, dynamic>> _defaultHeaders() async {
    final token =
        "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJhOTNhYTYzNTlkNDQwYjM0YjZmMDQzNTBkNmYxYjlkZSIsIm5iZiI6MTc1OTIyMjU2My4yNzQsInN1YiI6IjY4ZGI5YjIzNTJhZjVlMzA3M2UxZDI4NSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.uhonUTq8W6wUxsr5ZYI38tgRC7u6CgmVr6gB0SPgw4w";

    final header = {"Content-Type": "application/json", "Accept": "application/json"};
    if (token != null && token.isNotEmpty) {
      header["Authorization"] = "Bearer $token";
    }
    return header;
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    AppLogger.e("ERROR: ${err.message}");

    HelperFunction().printCurl(
      url: err.requestOptions.uri.toString(),
      method: err.requestOptions.method,
      headers: err.requestOptions.headers,
      body: err.requestOptions.data,
    );

    final retry = _shouldRetryRequest(err);
    if (retry) {
      try {
        final response = await dioRetryMechanism.scheduleRetryRequest(err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        handler.reject(err);
      }
    }

    return handler.reject(err);
  }

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final headers = await _defaultHeaders();
    options.headers.addAll(headers);
    HelperFunction().printCurl(
      url: options.uri.toString(),
      method: options.method,
      headers: options.headers,
      body: options.data,
    );
    return handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.i("RESPONSE → ${response.statusCode}");
    AppLogger.i("DATA → ${response.data}");
    // if (response.statusCode == 401) _handleSessionExpired();
    return handler.next(response);
  }

  bool _shouldRetryRequest(DioException err) {
    return err.error != null && err.error is SocketException;
  }
}
