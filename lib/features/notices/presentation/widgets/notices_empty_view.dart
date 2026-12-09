import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/widgets/status_view.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, this.filter});

  final NoticeFilter? filter;

  @override
  Widget build(BuildContext context) {
    final (icon, title, message) = switch (filter) {
      null || NoticeFilter.all => (
        Icons.campaign_rounded,
        LocaleKeys.states_emptyTitle,
        LocaleKeys.states_emptyMessage,
      ),
      NoticeFilter.unread => (
        Icons.task_alt_rounded,
        LocaleKeys.states_caughtUpTitle,
        LocaleKeys.states_caughtUpMessage,
      ),
      _ => (
        Icons.inbox_rounded,
        LocaleKeys.states_emptyCategoryTitle,
        LocaleKeys.states_emptyCategoryMessage,
      ),
    };

    return StatusView(
      icon: icon,
      title: context.tr(title),
      message: context.tr(message),
    );
  }
}
