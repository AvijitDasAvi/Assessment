import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:assessment/core/theme/app_colors.dart';
import 'package:assessment/core/theme/app_radius.dart';
import 'package:assessment/core/theme/app_spacing.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(
    const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.primarySoft,
      onPrimaryContainer: AppColors.ink,
      secondary: AppColors.primary,
      onSecondary: AppColors.white,
      error: AppColors.danger,
      onError: AppColors.white,
      errorContainer: AppColors.lightDangerSoft,
      onErrorContainer: AppColors.danger,
      surface: AppColors.white,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.lightMuted,
      surfaceContainerHighest: AppColors.lightSkeleton,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutline,
      inverseSurface: AppColors.ink,
      onInverseSurface: AppColors.white,
    ),
  );

  static ThemeData get dark => _build(
    const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.ink,
      primaryContainer: AppColors.darkPrimarySoft,
      onPrimaryContainer: AppColors.primarySoft,
      secondary: AppColors.darkPrimary,
      onSecondary: AppColors.ink,
      error: AppColors.danger,
      onError: AppColors.white,
      errorContainer: AppColors.darkDangerSoft,
      onErrorContainer: AppColors.danger,
      surface: AppColors.darkSurface,
      onSurface: AppColors.primarySoft,
      onSurfaceVariant: AppColors.darkMuted,
      surfaceContainerHighest: AppColors.darkSkeleton,
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutline,
      inverseSurface: AppColors.primarySoft,
      onInverseSurface: AppColors.ink,
    ),
  );

  static ThemeData _build(ColorScheme colors) {
    const spacing = AppSpacing();
    final isDark = colors.brightness == Brightness.dark;
    final base = ThemeData(useMaterial3: true, colorScheme: colors);
    final textTheme = base.textTheme.apply(
      bodyColor: colors.onSurface,
      displayColor: colors.onSurface,
    );

    return base.copyWith(
      scaffoldBackgroundColor: isDark
          ? AppColors.darkBackground
          : colors.surface,
      textTheme: textTheme,
      extensions: const [spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        foregroundColor: colors.onSurface,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: colors.outline),
        ),
      ),
      chipTheme: ChipThemeData(
        showCheckmark: false,
        padding: EdgeInsets.symmetric(horizontal: spacing.xs),
        shape: const StadiumBorder(),
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primary
              : colors.surface,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            color: states.contains(WidgetState.selected)
                ? colors.primary
                : colors.outline,
          ),
        ),
        labelStyle: textTheme.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? colors.onPrimary
                : colors.onSurfaceVariant,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.sm,
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.onInverseSurface,
        ),
        actionTextColor: isDark ? colors.primary : AppColors.amber,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
      ),
      dividerTheme: DividerThemeData(color: colors.outline, space: 1),
    );
  }
}
