import 'dart:async';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class DioRetryMechanism {
  final Dio dio;
  final Connectivity connectivity;

  DioRetryMechanism({required this.dio, required this.connectivity});

  Future<Response> scheduleRetryRequest(RequestOptions options) async {
    late StreamSubscription streamSubscription;

    final responseCompleter = Completer<Response>();

    streamSubscription = connectivity.onConnectivityChanged.listen((event) {
      // event is List<ConnectivityResult>
      if (!event.contains(ConnectivityResult.none)) {
        streamSubscription.cancel();

        responseCompleter.complete(
          dio.request(
            options.path,
            data: options.data,
            queryParameters: options.queryParameters,
            cancelToken: options.cancelToken,
            onReceiveProgress: options.onReceiveProgress,
            onSendProgress: options.onSendProgress,
          ),
        );
      }
    });

    return responseCompleter.future;
  }
}