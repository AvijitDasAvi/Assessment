import 'package:flutter/material.dart';

import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';

extension NoticeCategoryUi on NoticeCategory {
  String get labelKey => switch (this) {
    NoticeCategory.exams => LocaleKeys.categories_exams,
    NoticeCategory.classes => LocaleKeys.categories_classes,
    NoticeCategory.general => LocaleKeys.categories_general,
  };

  IconData get icon => switch (this) {
    NoticeCategory.exams => Icons.campaign_rounded,
    NoticeCategory.classes => Icons.videocam_rounded,
    NoticeCategory.general => Icons.description_rounded,
  };
}
