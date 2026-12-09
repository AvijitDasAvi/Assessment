import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/mock_api/mock_api_switches.dart';

class MockApiSwitchesSection extends ConsumerWidget {
  const MockApiSwitchesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final switches = ref.watch(mockApiSwitchesProvider);
    final notifier = ref.read(mockApiSwitchesProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(LocaleKeys.settings_mockApi),
          style: context.textTheme.titleSmall,
        ),
        SizedBox(height: context.spacing.xxs),
        Text(
          context.tr(LocaleKeys.settings_mockApiHint),
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        _SwitchRow(
          label: LocaleKeys.settings_failNextLoad,
          value: switches.failNextLoad,
          onChanged: notifier.setFailNextLoad,
        ),
        _SwitchRow(
          label: LocaleKeys.settings_failNextSave,
          value: switches.failNextSave,
          onChanged: notifier.setFailNextSave,
        ),
        _SwitchRow(
          label: LocaleKeys.settings_emptyResponse,
          value: switches.emptyResponse,
          onChanged: notifier.setEmptyResponse,
        ),
      ],
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      title: Text(context.tr(label)),
      value: value,
      onChanged: onChanged,
    );
  }
}
