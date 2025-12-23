import 'dart:io';
import 'package:dio/dio.dart';

/// ---------------------------------------------------------------------------
/// DioExceptionHandler
/// ---------------------------------------------------------------------------
/// Centralized handler for converting DioException into user-friendly messages
/// or error models.
///
/// Responsibility:
/// • Interpret DioException
/// • Classify network vs server vs unknown errors
/// • Return safe, readable error messages
///
/// NOTE:
/// This class should NOT show UI
/// This class should NOT log UI messages
/// ---------------------------------------------------------------------------
class DioExceptionHandler {
  static String handleException(DioException e) {
    switch (e.type) {
    // ----------------------------
    // Timeout errors
    // ----------------------------
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please try again.';

    // ----------------------------
    // Connection / network errors
    // ----------------------------
      case DioExceptionType.connectionError:
        if (e.error is SocketException) {
          return 'No internet connection. Please check your network.';
        }
        return 'Network connection error. Please try again.';

    // ----------------------------
    // Bad SSL / certificate issues
    // ----------------------------
      case DioExceptionType.badCertificate:
        return 'Secure connection failed. Please try again later.';

    // ----------------------------
    // Server responded with error
    // ----------------------------
      case DioExceptionType.badResponse:
        return _handleBadResponse(e);

    // ----------------------------
    // Request was cancelled
    // ----------------------------
      case DioExceptionType.cancel:
        return 'Request was cancelled. Please try again.';

    // ----------------------------
    // Unknown / unexpected error
    // ----------------------------
      case DioExceptionType.unknown:
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  /// Handles HTTP error responses (4xx / 5xx)
  static String _handleBadResponse(DioException e) {
    final response = e.response;

    if (response == null) {
      return 'Server error. Please try again later.';
    }

    // TMDB-style error response
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;

      if (data.containsKey('status_message')) {
        return data['status_message'] as String;
      }
    }

    // Fallback by HTTP status code
    switch (response.statusCode) {
      case 400:
        return 'Bad request. Please check your input.';
      case 401:
        return 'Unauthorized. Please login again.';
      case 403:
        return 'Access denied.';
      case 404:
        return 'Requested resource not found.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return 'Unexpected server error occurred.';
    }
  }
}
