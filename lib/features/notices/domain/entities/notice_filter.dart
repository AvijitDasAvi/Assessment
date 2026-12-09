import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';

enum NoticeFilter {
  all,
  unread,
  exams(NoticeCategory.exams),
  classes(NoticeCategory.classes),
  general(NoticeCategory.general);

  const NoticeFilter([this.category]);

  final NoticeCategory? category;

  bool matches(Notice notice) => switch (this) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !notice.isRead,
    _ => notice.category == category,
  };
}
