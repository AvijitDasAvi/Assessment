import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/attachment_chip.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/notice_category_icon.dart';

class NoticeDetails extends StatelessWidget {
  const NoticeDetails({super.key, required this.body, this.onOpenLink});

  final String body;
  final VoidCallback? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final openLink = onOpenLink;

    return Padding(
      padding: EdgeInsets.only(
        top: spacing.md,
        left: NoticeCategoryIcon.size + spacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            body,
            style: context.textTheme.bodyMedium?.copyWith(height: 1.45),
          ),
          if (openLink != null) ...[
            SizedBox(height: spacing.sm),
            AttachmentChip(onPressed: openLink),
          ],
        ],
      ),
    );
  }
}
