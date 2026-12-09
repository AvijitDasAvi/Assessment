import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:assessment/core/mock_api/mock_api_adapter.dart';
import 'package:assessment/core/mock_api/mock_api_switches.dart';
import 'package:assessment/core/mock_api/mock_notice_server.dart';
import 'package:assessment/core/network/api_endpoints.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final switches = ref.read(mockApiSwitchesProvider.notifier);
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  );
  dio.httpClientAdapter = MockApiAdapter(
    server: MockNoticeServer(switches),
    connectivity: Connectivity(),
  );
  ref.onDispose(dio.close);
  return dio;
}
