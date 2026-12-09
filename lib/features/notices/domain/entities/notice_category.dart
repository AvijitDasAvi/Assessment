enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromKey(String key) =>
      values.asNameMap()[key] ?? NoticeCategory.general;
}
