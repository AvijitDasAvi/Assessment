import 'package:flutter/material.dart';

import 'package:assessment/core/extensions/context_extensions.dart';
import 'package:assessment/core/layout/screen_size.dart';
import 'package:assessment/core/theme/app_radius.dart';
import 'package:assessment/core/widgets/skeleton_box.dart';
import 'package:assessment/core/widgets/skeleton_pulse.dart';

class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return SkeletonPulse(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: ScreenSize.horizontalPadding(context),
          vertical: spacing.sm,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (_, _) => const _SkeletonRow(),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Row(
      children: [
        const SkeletonBox(width: 52, height: 52, radius: AppRadius.md),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SkeletonBox(height: 12),
              SizedBox(height: spacing.sm),
              const FractionallySizedBox(
                widthFactor: 0.6,
                child: SkeletonBox(height: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
