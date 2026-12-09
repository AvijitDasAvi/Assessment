import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/notice_category_icon.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/unread_marker.dart';

class NoticeSummary extends StatelessWidget {
  const NoticeSummary({
    super.key,
    required this.category,
    required this.title,
    required this.meta,
    required this.isRead,
  });

  final NoticeCategory category;
  final String title;
  final String meta;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Row(
      children: [
        NoticeCategoryIcon(category: category),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: isRead ? FontWeight.w500 : FontWeight.w700,
                ),
              ),
              SizedBox(height: spacing.xxs),
              Text(
                meta,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (!isRead) ...[SizedBox(width: spacing.sm), const UnreadMarker()],
      ],
    );
  }
}
