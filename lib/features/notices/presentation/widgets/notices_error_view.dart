import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/widgets/status_view.dart';

class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return StatusView(
      icon: Icons.warning_amber_rounded,
      tone: StatusTone.error,
      title: context.tr(LocaleKeys.states_errorTitle),
      message: context.tr(LocaleKeys.states_errorMessage),
      actionLabel: context.tr(LocaleKeys.actions_retry),
      onAction: onRetry,
    );
  }
}
