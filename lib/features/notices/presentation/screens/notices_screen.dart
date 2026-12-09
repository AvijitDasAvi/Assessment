import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:assessment/core/extensions/snack_bar_extensions.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/utils/url_opener.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_controller.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_state.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_app_bar.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_ready_view.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_skeleton.dart';
import 'package:assessment/features/settings/presentation/widgets/settings_sheet.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final isReady = state.status == NoticesStatus.ready;

    return Scaffold(
      appBar: NoticesAppBar(
        unreadCount: isReady ? state.unreadCount : 0,
        showMarkAllAsRead: isReady && state.notices.isNotEmpty,
        onMarkAllAsRead: state.canMarkAllAsRead
            ? () => _save(
                context,
                action: controller.markAllAsRead,
                failureKey: LocaleKeys.feedback_markAllFailed,
              )
            : null,
        onOpenSettings: () => SettingsSheet.show(context),
      ),
      body: SafeArea(
        top: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: switch (state.status) {
            NoticesStatus.loading => const NoticesSkeleton(),
            NoticesStatus.failure => NoticesErrorView(
              onRetry: controller.retry,
            ),
            NoticesStatus.ready => NoticesReadyView(
              state: state,
              onRefresh: () => _refresh(context, controller),
              onFilterSelected: controller.selectFilter,
              onTap: (notice) => _save(
                context,
                action: () => controller.toggleNotice(notice.id),
                failureKey: LocaleKeys.feedback_markReadFailed,
              ),
              onToggleRead: (notice) =>
                  _toggleRead(context, controller, notice),
              onOpenLink: (link) => _openLink(context, link),
            ),
          },
        ),
      ),
    );
  }

  Future<void> _save(
    BuildContext context, {
    required Future<bool> Function() action,
    required String failureKey,
    VoidCallback? onSaved,
  }) async {
    final saved = await action();
    if (!context.mounted) return;
    if (saved) {
      onSaved?.call();
      return;
    }

    context.showAppSnackBar(
      message: context.tr(failureKey),
      actionLabel: context.tr(LocaleKeys.actions_retry),
      onAction: () => _save(
        context,
        action: action,
        failureKey: failureKey,
        onSaved: onSaved,
      ),
    );
  }

  Future<void> _toggleRead(
    BuildContext context,
    NoticesController controller,
    Notice notice,
  ) {
    final isRead = !notice.isRead;

    return _save(
      context,
      action: () => controller.setReadState(notice.id, isRead: isRead),
      failureKey: _failureKeyFor(isRead: isRead),
      onSaved: () => context.showAppSnackBar(
        message: context.tr(
          isRead
              ? LocaleKeys.feedback_markedRead
              : LocaleKeys.feedback_markedUnread,
        ),
        actionLabel: context.tr(LocaleKeys.actions_undo),
        onAction: () => _save(
          context,
          action: () => controller.setReadState(notice.id, isRead: !isRead),
          failureKey: _failureKeyFor(isRead: !isRead),
        ),
      ),
    );
  }

  String _failureKeyFor({required bool isRead}) => isRead
      ? LocaleKeys.feedback_markReadFailed
      : LocaleKeys.feedback_markUnreadFailed;

  Future<void> _refresh(
    BuildContext context,
    NoticesController controller,
  ) async {
    final refreshed = await controller.refresh();
    if (refreshed || !context.mounted) return;
    context.showAppSnackBar(
      message: context.tr(LocaleKeys.feedback_refreshFailed),
    );
  }

  Future<void> _openLink(BuildContext context, String link) async {
    final opened = await UrlOpener.open(link);
    if (opened || !context.mounted) return;
    context.showAppSnackBar(
      message: context.tr(LocaleKeys.feedback_linkFailed),
    );
  }
}
