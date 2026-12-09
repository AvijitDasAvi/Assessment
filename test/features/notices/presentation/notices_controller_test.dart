import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assessment/features/notices/domain/entities/notice_filter.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_controller.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_state.dart';

import '../../../helpers/fake_notice_repository.dart';

void main() {
  late FakeNoticeRepository repository;
  late ProviderContainer container;

  NoticesState readState() => container.read(noticesControllerProvider);
  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);

  Future<void> loadNotices() async {
    readState();
    await Future<void>.delayed(Duration.zero);
  }

  setUp(() {
    repository = FakeNoticeRepository([
      buildNotice('a'),
      buildNotice('b'),
      buildNotice('c', isRead: true),
    ]);
    container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    );
  });

  test('loads notices and counts unread ones', () async {
    await loadNotices();

    expect(readState().status, NoticesStatus.ready);
    expect(readState().unreadCount, 2);
  });

  test('shows failure on load error and recovers on retry', () async {
    repository.failNextFetch = true;
    await loadNotices();
    expect(readState().status, NoticesStatus.failure);

    await controller().retry();
    expect(readState().status, NoticesStatus.ready);
  });

  test('opening a notice marks it read before the save completes', () async {
    await loadNotices();
    repository.saveGate = Completer<void>();

    final pending = controller().toggleNotice('a');

    expect(readState().expandedId, 'a');
    expect(readState().noticeById('a')!.isRead, isTrue);
    expect(readState().unreadCount, 1);

    repository.saveGate!.complete();
    expect(await pending, isTrue);
    expect(readState().pendingIds, isEmpty);
  });

  test('a failed save rolls the notice back to unread', () async {
    await loadNotices();
    repository.failNextSave = true;

    final saved = await controller().toggleNotice('a');

    expect(saved, isFalse);
    expect(readState().noticeById('a')!.isRead, isFalse);
    expect(readState().expandedId, isNull);
    expect(readState().unreadCount, 2);
  });

  test('double taps send a single save request', () async {
    await loadNotices();
    repository.saveGate = Completer<void>();

    final first = controller().toggleNotice('a');
    final second = controller().toggleNotice('a');
    repository.saveGate!.complete();
    await Future.wait([first, second]);

    expect(repository.calls.where((call) => call == 'read:a'), hasLength(1));
    expect(readState().expandedId, 'a');
  });

  test('mark all read rolls back every notice on failure', () async {
    await loadNotices();
    repository.failNextSave = true;

    final saved = await controller().markAllAsRead();

    expect(saved, isFalse);
    expect(readState().unreadCount, 2);
    expect(readState().isMarkingAll, isFalse);
  });

  test('the unread filter keeps the opened notice visible', () async {
    await loadNotices();
    controller().selectFilter(NoticeFilter.unread);

    await controller().toggleNotice('a');

    expect(readState().visibleNotices.map((notice) => notice.id), ['a', 'b']);
  });
}
