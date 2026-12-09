import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:assessment/core/config/app_assets.dart';
import 'package:assessment/core/mock_api/mock_api_switches.dart';
import 'package:assessment/core/mock_api/mock_response.dart';
import 'package:assessment/core/network/api_endpoints.dart';

class MockNoticeServer {
  MockNoticeServer(this._switches);

  static final _singleNoticePath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  final MockApiSwitches _switches;
  List<Map<String, Object?>>? _notices;

  Future<MockResponse> handle({
    required String method,
    required String path,
    required Map<String, dynamic> query,
  }) async {
    final notices = await _loadNotices();

    if (method == 'GET' && path == ApiEndpoints.notices) {
      return _getNotices(notices, unreadOnly: query['filter'] == 'unread');
    }
    if (method != 'POST') return const MockResponse.notFound();

    if (_switches.consumeSaveFailure()) return const MockResponse.serverError();

    if (path == ApiEndpoints.readAll) return _markAllAsRead(notices);

    final match = _singleNoticePath.firstMatch(path);
    if (match == null) return const MockResponse.notFound();
    return _setReadState(notices, match.group(1)!, match.group(2) == 'read');
  }

  MockResponse _getNotices(
    List<Map<String, Object?>> notices, {
    required bool unreadOnly,
  }) {
    if (_switches.consumeLoadFailure()) return const MockResponse.serverError();

    final visible = _switches.emptyResponse
        ? const <Map<String, Object?>>[]
        : notices.where((notice) => !unreadOnly || notice['is_read'] != true);

    return MockResponse.ok({
      'server_time': DateTime.now().toIso8601String(),
      'notices': [...visible],
    });
  }

  MockResponse _setReadState(
    List<Map<String, Object?>> notices,
    String id,
    bool isRead,
  ) {
    final index = notices.indexWhere((notice) => notice['id'] == id);
    if (index == -1) return const MockResponse.notFound();

    notices[index] = {...notices[index], 'is_read': isRead};
    return MockResponse.ok({'id': id, 'is_read': isRead});
  }

  MockResponse _markAllAsRead(List<Map<String, Object?>> notices) {
    var updated = 0;
    for (var i = 0; i < notices.length; i++) {
      if (notices[i]['is_read'] == true) continue;
      notices[i] = {...notices[i], 'is_read': true};
      updated++;
    }
    return MockResponse.ok({'updated': updated});
  }

  Future<List<Map<String, Object?>>> _loadNotices() async {
    final cached = _notices;
    if (cached != null) return cached;

    final raw = jsonDecode(
      await rootBundle.loadString(AppAssets.mockNotices),
    ) as Map<String, dynamic>;
    final recordedAt = DateTime.parse(raw['server_time'] as String);
    final shift = DateTime.now().difference(recordedAt);

    return _notices = [
      for (final notice in raw['notices'] as List<dynamic>)
        {
          ...notice as Map<String, dynamic>,
          'published_at': DateTime.parse(notice['published_at'] as String)
              .add(shift)
              .toIso8601String(),
        },
    ];
  }
}
