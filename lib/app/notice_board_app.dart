import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:assessment/app/router/app_router.dart';
import 'package:assessment/core/localization/locale_keys.g.dart';
import 'package:assessment/core/theme/app_theme.dart';

class NoticeBoardApp extends ConsumerWidget {
  const NoticeBoardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      onGenerateTitle: (context) => context.tr(LocaleKeys.app_title),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
