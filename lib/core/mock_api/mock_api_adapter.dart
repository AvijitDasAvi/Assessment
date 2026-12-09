import 'dart:convert';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import 'package:assessment/core/config/app_config.dart';
import 'package:assessment/core/mock_api/mock_notice_server.dart';

class MockApiAdapter implements HttpClientAdapter {
  MockApiAdapter({required this._server, required this._connectivity});

  final MockNoticeServer _server;
  final Connectivity _connectivity;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future<void>.delayed(
      isLoad ? AppConfig.loadDelay : AppConfig.saveDelay,
    );

    final connection = await _connectivity.checkConnectivity();
    if (connection.contains(ConnectivityResult.none)) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    final response = await _server.handle(
      method: options.method,
      path: options.uri.path,
      query: options.uri.queryParameters,
    );

    return ResponseBody.fromString(
      jsonEncode(response.body),
      response.statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
