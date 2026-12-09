import 'package:flutter/material.dart';

import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/notice_card.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_swipe_background.dart';

class SwipeableNoticeCard extends StatelessWidget {
  const SwipeableNoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.referenceTime,
    required this.onTap,
    required this.onToggleRead,
    required this.onOpenLink,
  });

  final Notice notice;
  final bool isExpanded;
  final DateTime referenceTime;
  final VoidCallback onTap;
  final VoidCallback onToggleRead;
  final ValueChanged<String> onOpenLink;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('swipe-${notice.id}'),
      confirmDismiss: (_) async {
        onToggleRead();
        return false;
      },
      background: NoticeSwipeBackground(
        isRead: notice.isRead,
        alignment: AlignmentDirectional.centerStart,
      ),
      secondaryBackground: NoticeSwipeBackground(
        isRead: notice.isRead,
        alignment: AlignmentDirectional.centerEnd,
      ),
      child: NoticeCard(
        notice: notice,
        isExpanded: isExpanded,
        referenceTime: referenceTime,
        onTap: onTap,
        onOpenLink: onOpenLink,
      ),
    );
  }
}
