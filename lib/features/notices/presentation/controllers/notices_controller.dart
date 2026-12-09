import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:assessment/core/errors/app_exception.dart';
import 'package:assessment/features/notices/domain/entities/notice_feed.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_state.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  late NoticeRepository _repository;

  @override
  NoticesState build() {
    _repository = ref.watch(noticeRepositoryProvider);
    unawaited(_load());
    return const NoticesState();
  }

  Future<void> retry() async {
    state = state.copyWith(status: NoticesStatus.loading);
    await _load();
  }

  Future<bool> refresh() async {
    try {
      _applyFeed(await _repository.fetchNotices());
      return true;
    } on AppException {
      return false;
    }
  }

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(filter: filter, expandedId: null);
  }

  Future<bool> toggleNotice(String id) async {
    if (state.pendingIds.contains(id)) return true;
    if (state.expandedId == id) {
      state = state.copyWith(expandedId: null);
      return true;
    }
    return openNotice(id);
  }

  Future<bool> openNotice(String id) async {
    final notice = state.noticeById(id);
    if (notice == null) return true;

    state = state.copyWith(expandedId: id);
    if (notice.isRead) return true;

    final saved = await _updateReadState(
      {id},
      isRead: true,
      request: () => _repository.markAsRead(id),
    );
    if (!saved && state.expandedId == id) {
      state = state.copyWith(expandedId: null);
    }
    return saved;
  }

  Future<bool> setReadState(String id, {required bool isRead}) async {
    final notice = state.noticeById(id);
    if (notice == null || notice.isRead == isRead) return true;

    if (!isRead && state.expandedId == id) {
      state = state.copyWith(expandedId: null);
    }
    return _updateReadState(
      {id},
      isRead: isRead,
      request: () =>
          isRead ? _repository.markAsRead(id) : _repository.markAsUnread(id),
    );
  }

  Future<bool> markAllAsRead() async {
    if (state.isMarkingAll) return true;

    final ids = {
      for (final notice in state.notices)
        if (!notice.isRead && !state.pendingIds.contains(notice.id)) notice.id,
    };
    if (ids.isEmpty) return true;

    state = state.copyWith(isMarkingAll: true);
    final saved = await _updateReadState(
      ids,
      isRead: true,
      request: () => _repository.markAllAsRead(ids),
    );
    state = state.copyWith(isMarkingAll: false);
    return saved;
  }

  Future<void> _load() async {
    try {
      _applyFeed(await _repository.fetchNotices());
    } on AppException {
      state = state.copyWith(status: NoticesStatus.failure);
    }
  }

  void _applyFeed(NoticeFeed feed) {
    final pending = {
      for (final notice in state.notices)
        if (state.pendingIds.contains(notice.id)) notice.id: notice.isRead,
    };

    state = state.copyWith(
      status: NoticesStatus.ready,
      serverTime: feed.serverTime,
      notices: [
        for (final notice in feed.notices)
          pending.containsKey(notice.id)
              ? notice.copyWith(isRead: pending[notice.id]!)
              : notice,
      ],
    );
  }

  Future<bool> _updateReadState(
    Set<String> ids, {
    required bool isRead,
    required Future<void> Function() request,
  }) async {
    if (ids.any(state.pendingIds.contains)) return true;

    _setReadFlags(ids, isRead: isRead);
    state = state.copyWith(pendingIds: {...state.pendingIds, ...ids});

    try {
      await request();
      return true;
    } on AppException {
      _setReadFlags(ids, isRead: !isRead);
      return false;
    } finally {
      state = state.copyWith(pendingIds: state.pendingIds.difference(ids));
    }
  }

  void _setReadFlags(Set<String> ids, {required bool isRead}) {
    state = state.copyWith(
      notices: [
        for (final notice in state.notices)
          ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
      ],
    );
  }
}
