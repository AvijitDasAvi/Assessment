import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';

part 'notices_state.freezed.dart';

enum NoticesStatus { loading, ready, failure }

@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    @Default(NoticesStatus.loading) NoticesStatus status,
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool isMarkingAll,
    DateTime? serverTime,
    String? expandedId,
  }) = _NoticesState;

  const NoticesState._();

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool get canMarkAllAsRead => unreadCount > 0 && !isMarkingAll;

  List<Notice> get visibleNotices => notices
      .where((notice) => filter.matches(notice) || notice.id == expandedId)
      .toList();

  Notice? noticeById(String id) {
    for (final notice in notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }
}
