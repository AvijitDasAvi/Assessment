import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/features/notices/domain/entities/notice_filter.dart';
import 'package:assessment/features/notices/presentation/extensions/notice_category_ui.dart';

extension NoticeFilterUi on NoticeFilter {
  String get labelKey => switch (this) {
    NoticeFilter.all => LocaleKeys.filters_all,
    NoticeFilter.unread => LocaleKeys.filters_unread,
    _ => category!.labelKey,
  };
}
