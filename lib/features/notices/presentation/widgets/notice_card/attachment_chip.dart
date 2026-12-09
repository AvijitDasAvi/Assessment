import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';

class AttachmentChip extends StatelessWidget {
  const AttachmentChip({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final primary = context.colors.primary;

    return ActionChip(
      onPressed: onPressed,
      avatar: Icon(Icons.attach_file_rounded, size: 18, color: primary),
      label: Text(context.tr(LocaleKeys.notices_attachment)),
      labelStyle: context.textTheme.labelLarge?.copyWith(color: primary),
      side: BorderSide(color: primary.withValues(alpha: 0.4)),
    );
  }
}
