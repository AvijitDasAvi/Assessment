import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/layout/screen_size.dart';
import 'package:assessment/core/widgets/scrollable_fill.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:assessment/features/notices/presentation/widgets/swipeable_notice_card.dart';

class NoticeList extends StatelessWidget {
  const NoticeList({
    super.key,
    required this.notices,
    required this.filter,
    required this.expandedId,
    required this.referenceTime,
    required this.onTap,
    required this.onToggleRead,
    required this.onOpenLink,
  });

  final List<Notice> notices;
  final NoticeFilter filter;
  final String? expandedId;
  final DateTime referenceTime;
  final ValueChanged<Notice> onTap;
  final ValueChanged<Notice> onToggleRead;
  final ValueChanged<String> onOpenLink;

  @override
  Widget build(BuildContext context) {
    if (notices.isEmpty) {
      return ScrollableFill(child: NoticesEmptyView(filter: filter));
    }

    final spacing = context.spacing;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        ScreenSize.horizontalPadding(context),
        spacing.xs,
        ScreenSize.horizontalPadding(context),
        spacing.xxl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return SwipeableNoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          isExpanded: notice.id == expandedId,
          referenceTime: referenceTime,
          onTap: () => onTap(notice),
          onToggleRead: () => onToggleRead(notice),
          onOpenLink: onOpenLink,
        );
      },
    );
  }
}
