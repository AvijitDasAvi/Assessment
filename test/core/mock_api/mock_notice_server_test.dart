import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assessment/core/mock_api/mock_api_switches.dart';
import 'package:assessment/core/mock_api/mock_notice_server.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer container;
  late MockNoticeServer server;

  MockApiSwitches switches() =>
      container.read(mockApiSwitchesProvider.notifier);

  Future<List<dynamic>> getNotices({bool unreadOnly = false}) async {
    final response = await server.handle(
      method: 'GET',
      path: '/notices',
      query: unreadOnly ? {'filter': 'unread'} : {},
    );
    return response.body['notices']! as List<dynamic>;
  }

  setUp(() {
    container = ProviderContainer.test();
    container.read(mockApiSwitchesProvider);
    server = MockNoticeServer(switches());
  });

  test('serves twelve notices and filters unread ones', () async {
    expect(await getNotices(), hasLength(12));
    expect(await getNotices(unreadOnly: true), hasLength(6));
  });

  test('keeps read state in memory between calls', () async {
    final response = await server.handle(
      method: 'POST',
      path: '/notices/n_001/read',
      query: {},
    );

    expect(response.body, {'id': 'n_001', 'is_read': true});
    expect(await getNotices(unreadOnly: true), hasLength(5));
  });

  test('read-all reports how many notices changed', () async {
    final response = await server.handle(
      method: 'POST',
      path: '/notices/read-all',
      query: {},
    );

    expect(response.body, {'updated': 6});
    expect(await getNotices(unreadOnly: true), isEmpty);
  });

  test('the debug switch fails the next load only once', () async {
    switches().setFailNextLoad(true);

    final failed = await server.handle(
      method: 'GET',
      path: '/notices',
      query: {},
    );

    expect(failed.statusCode, 500);
    expect(await getNotices(), hasLength(12));
  });
}
