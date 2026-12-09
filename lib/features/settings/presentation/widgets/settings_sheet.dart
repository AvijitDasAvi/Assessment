import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/layout/screen_size.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/features/settings/presentation/widgets/language_selector.dart';
import 'package:assessment/features/settings/presentation/widgets/mock_api_switches_section.dart';

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: ScreenSize.maxContentWidth),
      builder: (_) => const SettingsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(spacing.xl, 0, spacing.xl, spacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.tr(LocaleKeys.settings_title),
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              context.tr(LocaleKeys.settings_language),
              style: context.textTheme.titleSmall,
            ),
            SizedBox(height: spacing.sm),
            const LanguageSelector(),
            SizedBox(height: spacing.lg),
            const Divider(),
            SizedBox(height: spacing.lg),
            const MockApiSwitchesSection(),
          ],
        ),
      ),
    );
  }
}
