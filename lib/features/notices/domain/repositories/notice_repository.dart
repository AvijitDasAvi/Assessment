import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:assessment/features/notices/domain/entities/notice_feed.dart';

part 'notice_repository.g.dart';

abstract interface class NoticeRepository {
  Future<NoticeFeed> fetchNotices();

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<void> markAllAsRead(Set<String> ids);
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();
