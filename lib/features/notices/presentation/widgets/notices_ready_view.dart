import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/layout/screen_size.dart';
import 'package:assessment/core/widgets/scrollable_fill.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';
import 'package:assessment/features/notices/presentation/controllers/notices_state.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_list.dart';
import 'package:assessment/features/notices/presentation/widgets/notices_empty_view.dart';

class NoticesReadyView extends StatelessWidget {
  const NoticesReadyView({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onFilterSelected,
    required this.onTap,
    required this.onToggleRead,
    required this.onOpenLink,
  });

  final NoticesState state;
  final RefreshCallback onRefresh;
  final ValueChanged<NoticeFilter> onFilterSelected;
  final ValueChanged<Notice> onTap;
  final ValueChanged<Notice> onToggleRead;
  final ValueChanged<String> onOpenLink;

  @override
  Widget build(BuildContext context) {
    final hasNotices = state.notices.isNotEmpty;
    final padding = ScreenSize.horizontalPadding(context);

    return Column(
      children: [
        if (hasNotices)
          Padding(
            padding: EdgeInsets.fromLTRB(
              padding,
              context.spacing.xs,
              padding,
              context.spacing.md,
            ),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: NoticeFilterBar(
                selected: state.filter,
                onSelected: onFilterSelected,
              ),
            ),
          ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: hasNotices
                ? NoticeList(
                    notices: state.visibleNotices,
                    filter: state.filter,
                    expandedId: state.expandedId,
                    referenceTime: state.serverTime ?? DateTime.now(),
                    onTap: onTap,
                    onToggleRead: onToggleRead,
                    onOpenLink: onOpenLink,
                  )
                : const ScrollableFill(child: NoticesEmptyView()),
          ),
        ),
      ],
    );
  }
}
