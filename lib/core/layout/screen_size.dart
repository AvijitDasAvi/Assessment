import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'package:assessment/core/extensions/context_extensions.dart';

enum ScreenSize {
  compact,
  medium,
  expanded;

  static const maxContentWidth = 640.0;

  static ScreenSize fromWidth(double width) {
    if (width >= 1024) return ScreenSize.expanded;
    if (width >= 600) return ScreenSize.medium;
    return ScreenSize.compact;
  }

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final spacing = context.spacing;
    final base = switch (fromWidth(width)) {
      ScreenSize.compact => spacing.lg,
      ScreenSize.medium => spacing.xl,
      ScreenSize.expanded => spacing.xxl,
    };
    return math.max(base, (width - maxContentWidth) / 2);
  }
}
