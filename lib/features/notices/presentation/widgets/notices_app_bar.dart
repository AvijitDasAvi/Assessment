import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/layout/screen_size.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/widgets/count_badge.dart';

class NoticesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoticesAppBar({
    super.key,
    required this.unreadCount,
    required this.showMarkAllAsRead,
    required this.onMarkAllAsRead,
    required this.onOpenSettings,
  });

  final int unreadCount;
  final bool showMarkAllAsRead;
  final VoidCallback? onMarkAllAsRead;
  final VoidCallback onOpenSettings;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final padding = ScreenSize.horizontalPadding(context);

    return AppBar(
      titleSpacing: padding,
      actionsPadding: EdgeInsetsDirectional.only(end: padding - spacing.sm),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              context.tr(LocaleKeys.notices_title),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (unreadCount > 0) ...[
            SizedBox(width: spacing.sm),
            CountBadge(
              count: unreadCount,
              semanticsLabel: context.tr(
                LocaleKeys.notices_unreadBadge,
                args: ['$unreadCount'],
              ),
            ),
          ],
        ],
      ),
      actions: [
        if (showMarkAllAsRead)
          TextButton(
            onPressed: onMarkAllAsRead,
            child: Text(context.tr(LocaleKeys.notices_markAllRead)),
          ),
        IconButton(
          onPressed: onOpenSettings,
          tooltip: context.tr(LocaleKeys.settings_title),
          icon: const Icon(Icons.tune_rounded),
        ),
      ],
    );
  }
}
