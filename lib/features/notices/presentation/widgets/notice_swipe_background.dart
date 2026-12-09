import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/theme/app_radius.dart';

class NoticeSwipeBackground extends StatelessWidget {
  const NoticeSwipeBackground({
    super.key,
    required this.isRead,
    required this.alignment,
  });

  final bool isRead;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isRead ? Icons.mark_email_unread_rounded : Icons.done_all_rounded,
            color: colors.primary,
          ),
          SizedBox(width: context.spacing.sm),
          Text(
            context.tr(
              isRead ? LocaleKeys.swipe_markUnread : LocaleKeys.swipe_markRead,
            ),
            style: context.textTheme.labelLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
