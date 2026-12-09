import 'package:flutter/material.dart';

import 'package:assessment/core/config/app_config.dart';

extension SnackBarContext on BuildContext {
  void showAppSnackBar({
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final action = actionLabel != null && onAction != null
        ? SnackBarAction(label: actionLabel.toUpperCase(), onPressed: onAction)
        : null;

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: action,
          persist: false,
          duration: AppConfig.snackBarDuration,
        ),
      );
  }
}
