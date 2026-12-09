import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/localization/app_locales.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<Locale>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(
            value: AppLocales.english,
            label: Text(context.tr(LocaleKeys.settings_english)),
          ),
          ButtonSegment(
            value: AppLocales.bangla,
            label: Text(context.tr(LocaleKeys.settings_bangla)),
          ),
        ],
        selected: {context.locale},
        onSelectionChanged: (selection) => context.setLocale(selection.first),
      ),
    );
  }
}
