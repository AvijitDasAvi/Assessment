import 'package:dio/dio.dart';

import 'package:assessment/core/errors/app_exception.dart';
import 'package:assessment/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:assessment/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:assessment/features/notices/domain/entities/notice_feed.dart';
import 'package:assessment/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  const NoticeRepositoryImpl({required this._remote, required this._local});

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;

  @override
  Future<NoticeFeed> fetchNotices() => _guard(() async {
    final feed = await _remote.fetchNotices();
    return feed.toEntity(_local.readStates());
  });

  @override
  Future<void> markAsRead(String id) => _guard(() async {
    await _remote.markAsRead(id);
    await _local.saveReadStates({id: true});
  });

  @override
  Future<void> markAsUnread(String id) => _guard(() async {
    await _remote.markAsUnread(id);
    await _local.saveReadStates({id: false});
  });

  @override
  Future<void> markAllAsRead(Set<String> ids) => _guard(() async {
    await _remote.markAllAsRead();
    await _local.saveReadStates({for (final id in ids) id: true});
  });

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw AppException(_typeOf(error));
    } on FormatException {
      throw const AppException(AppExceptionType.unknown);
    }
  }

  AppExceptionType _typeOf(DioException error) => switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => AppExceptionType.network,
    DioExceptionType.badResponse => AppExceptionType.server,
    _ => AppExceptionType.unknown,
  };
}
