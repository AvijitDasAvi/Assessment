import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

import 'package:assessment/core/localization/locale_keys.g.dart';

abstract final class RelativeTimeFormatter {
  static String format(
    BuildContext context, {
    required DateTime time,
    required DateTime now,
  }) {
    final locale = context.locale.toString();
    final numbers = NumberFormat.decimalPattern(locale);
    final difference = now.difference(time);
    final dayGap = _calendarDay(now).difference(_calendarDay(time)).inDays;

    if (difference.inMinutes < 1) return context.tr(LocaleKeys.time_justNow);
    if (difference.inHours < 1) {
      return context.tr(
        LocaleKeys.time_minutesAgo,
        args: [numbers.format(difference.inMinutes)],
      );
    }
    if (dayGap == 0) {
      return context.tr(
        LocaleKeys.time_hoursAgo,
        args: [numbers.format(difference.inHours)],
      );
    }
    if (dayGap == 1) return context.tr(LocaleKeys.time_yesterday);
    if (dayGap < 7) return DateFormat.E(locale).format(time);
    return DateFormat.MMMd(locale).format(time);
  }

  static DateTime _calendarDay(DateTime time) =>
      DateTime.utc(time.year, time.month, time.day);
}
