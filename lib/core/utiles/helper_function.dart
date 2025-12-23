import 'dart:convert';

import 'package:dio/dio.dart';

import 'app_logger.dart';

class HelperFunction {
  void printCurl({required String url, required String method, Map<String, dynamic>? headers, dynamic body}) {
    if (body is FormData) {
      AppLogger.i("---- CURL MULTIPART ----");
      AppLogger.i("URL: $url");
      AppLogger.i("Method: $method");

      // Print headers
      headers?.forEach((key, value) {
        AppLogger.i("Header: $key: $value");
      });

      // Print text fields
      for (var field in body.fields) {
        AppLogger.i("Field: ${field.key} = ${field.value}");
      }

      // Print file names
      for (var file in body.files) {
        AppLogger.i("File: ${file.key} = ${file.value.filename}");
      }

      return;
    }

    final buffer = StringBuffer();

    buffer.write("curl -X $method ");

    // Add headers
    headers?.forEach((key, value) {
      buffer.write("-H \"$key: $value\" ");
    });

    // Add body
    if (body != null) {
      final bodyString = (body is String) ? body : const JsonEncoder().convert(body);
      buffer.write("-d \'$bodyString\' ");
    }

    buffer.write("\"$url\"");

    AppLogger.i("CURL X :");
    AppLogger.i(buffer.toString());
  }
}
