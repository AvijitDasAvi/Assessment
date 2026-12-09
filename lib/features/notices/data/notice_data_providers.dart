import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:assessment/core/network/dio_provider.dart';
import 'package:assessment/core/storage/shared_preferences_provider.dart';
import 'package:assessment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

NoticeRepository createNoticeRepository(Ref ref) => NoticeRepositoryImpl(
  remote: NoticeRemoteDataSource(ref.watch(dioProvider)),
  local: NoticeLocalDataSource(ref.watch(sharedPreferencesProvider)),
);
