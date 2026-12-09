import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:assessment/app/notice_board_app.dart';
import 'package:assessment/core/localization/app_locales.dart';
import 'package:assessment/core/storage/shared_preferences_provider.dart';
import 'package:assessment/features/notices/data/notice_data_providers.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initializeDateFormatting();
  final preferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        noticeRepositoryProvider.overrideWith(createNoticeRepository),
      ],
      child: EasyLocalization(
        supportedLocales: AppLocales.supported,
        path: AppLocales.path,
        fallbackLocale: AppLocales.fallback,
        child: const NoticeBoardApp(),
      ),
    ),
  );
}
