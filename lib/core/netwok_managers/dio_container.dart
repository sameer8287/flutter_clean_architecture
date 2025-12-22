import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/netwok_managers/rest_client.dart';
import '../config/app_config.dart';
import '../utiles/app_logger.dart';

final restClient = RestClient(getDio(), baseUrl: AppConfig().environment.baseUrl);

final dio = getDio();

Dio getDio() {
  BaseOptions options = BaseOptions(
    receiveDataWhenStatusError: true,
    connectTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 20),
    sendTimeout: const Duration(seconds: 20),
    headers: {'Content-Type': 'application/json', 'Accept': 'application/json', 'Authorization': "Bearer "},
  );

  Dio dio = Dio(options);

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        // Do something before request is sent
        _printCurl(options);
        return handler.next(options); //continue
      },
      onResponse: (response, handler) {
        // Do something with response data
        AppLogger.i("Response ${response.toString()}");
        return handler.next(response); // continue
      },
      onError: (DioError e, handler) {
        // Do something with response error
        AppLogger.e(e.message.toString());
        return handler.next(e); //continue
      },
    ),
  );
  return dio;
}


// import 'package:dio/dio.dart';
// import '../utiles/app_logger.dart';
//
// class DioClient {
//   static Dio create() {
//     final dio = Dio(
//       BaseOptions(
//         baseUrl: "https://api.example.com",
//         connectTimeout: const Duration(seconds: 30),
//         receiveTimeout: const Duration(seconds: 30),
//         headers: {"Content-Type": "application/json"},
//       ),
//     );
//
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           // Do something before request is sent
//           _printCurl(options);
//           return handler.next(options); //continue
//         },
//         onResponse: (response, handler) {
//           // Do something with response data
//           AppLogger.i("Response ${response.toString()}");
//           return handler.next(response); // continue
//         },
//         onError: (DioError e, handler) {
//           // Do something with response error
//           AppLogger.e(e.message.toString());
//           return handler.next(e); //continue
//         },
//       ),
//     );
//
//     return dio;
//   }
// }
//
void _printCurl(RequestOptions options) {
  final method = options.method;
  final url = options.uri.toString();
  final headers = options.headers.entries.map((e) => "-H '${e.key}: ${e.value}'").join(' ');
  final data = options.data != null ? "-d '${options.data}'" : '';
  final curl = "curl -X $method $headers $data '$url'";
  AppLogger.i(curl); // logs the curl
}
