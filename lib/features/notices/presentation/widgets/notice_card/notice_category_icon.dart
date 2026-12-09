import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/theme/app_radius.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';
import 'package:assessment/features/notices/presentation/extensions/notice_category_ui.dart';

class NoticeCategoryIcon extends StatelessWidget {
  const NoticeCategoryIcon({super.key, required this.category});

  static const size = 44.0;

  final NoticeCategory category;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Icon(category.icon, size: 22, color: context.colors.primary),
    );
  }
}
