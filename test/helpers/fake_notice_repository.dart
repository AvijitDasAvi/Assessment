import 'dart:async';

import 'package:assessment/core/errors/app_exception.dart';
import 'package:assessment/features/notices/domain/entities/localized_text.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';
import 'package:assessment/features/notices/domain/entities/notice_feed.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

Notice buildNotice(String id, {bool isRead = false}) => Notice(
  id: id,
  category: NoticeCategory.general,
  title: LocalizedText(en: 'Title $id', bn: 'শিরোনাম $id'),
  body: LocalizedText(en: 'Body $id', bn: 'বিবরণ $id'),
  publishedAt: DateTime(2026, 12, 9),
  isRead: isRead,
);

class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  List<Notice> notices;
  bool failNextFetch = false;
  bool failNextSave = false;
  Completer<void>? saveGate;
  final List<String> calls = [];

  @override
  Future<NoticeFeed> fetchNotices() async {
    calls.add('fetch');
    if (failNextFetch) {
      failNextFetch = false;
      throw const AppException(AppExceptionType.network);
    }
    return NoticeFeed(serverTime: DateTime(2026, 12, 9, 12), notices: notices);
  }

  @override
  Future<void> markAsRead(String id) => _save('read:$id');

  @override
  Future<void> markAsUnread(String id) => _save('unread:$id');

  @override
  Future<void> markAllAsRead(Set<String> ids) => _save('readAll');

  Future<void> _save(String call) async {
    calls.add(call);
    await saveGate?.future;
    if (failNextSave) {
      failNextSave = false;
      throw const AppException(AppExceptionType.server);
    }
  }
}
