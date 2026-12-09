import 'package:flutter/widgets.dart';

import 'package:assessment/core/config/app_assets.dart';

abstract final class AppLocales {
  static const english = Locale('en');
  static const bangla = Locale('bn');
  static const supported = [english, bangla];
  static const fallback = english;
  static const path = AppAssets.translations;
}
