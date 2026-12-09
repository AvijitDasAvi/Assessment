import 'package:flutter/material.dart';

import 'package:assessment/core/theme/app_spacing.dart';

extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  AppSpacing get spacing => theme.extension<AppSpacing>()!;
}
