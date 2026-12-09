import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/theme/app_radius.dart';

class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count, this.semanticsLabel});

  final int count;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final label = NumberFormat.decimalPattern(context.locale.toString())
        .format(count);

    return Semantics(
      label: semanticsLabel,
      excludeSemantics: semanticsLabel != null,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Container(
          key: ValueKey(count),
          constraints: const BoxConstraints(minWidth: 22),
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.sm - context.spacing.xxs,
            vertical: context.spacing.xxs,
          ),
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colors.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
