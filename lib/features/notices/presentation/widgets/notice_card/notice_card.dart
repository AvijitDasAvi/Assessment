import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/utils/relative_time_formatter.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/presentation/extensions/notice_category_ui.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/notice_details.dart';
import 'package:assessment/features/notices/presentation/widgets/notice_card/notice_summary.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.referenceTime,
    required this.onTap,
    required this.onOpenLink,
  });

  static const _animationDuration = Duration(milliseconds: 220);

  final Notice notice;
  final bool isExpanded;
  final DateTime referenceTime;
  final VoidCallback onTap;
  final ValueChanged<String> onOpenLink;

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;
    final title = notice.title.resolve(languageCode);
    final link = notice.link;
    final meta = [
      RelativeTimeFormatter.format(
        context,
        time: notice.publishedAt,
        now: referenceTime,
      ),
      context.tr(notice.category.labelKey),
    ].join(' · ');
    final status = context.tr(
      notice.isRead ? LocaleKeys.notices_read : LocaleKeys.notices_unread,
    );

    return Semantics(
      button: true,
      expanded: isExpanded,
      value: status,
      child: AnimatedOpacity(
        opacity: notice.isRead && !isExpanded ? 0.55 : 1,
        duration: _animationDuration,
        child: Card(
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: AnimatedSize(
                duration: _animationDuration,
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NoticeSummary(
                      category: notice.category,
                      title: title,
                      meta: meta,
                      isRead: notice.isRead,
                    ),
                    if (isExpanded)
                      NoticeDetails(
                        body: notice.body.resolve(languageCode),
                        onOpenLink: link == null
                            ? null
                            : () => onOpenLink(link),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
