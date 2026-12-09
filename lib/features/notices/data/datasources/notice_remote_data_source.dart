import 'package:dio/dio.dart';

import 'package:assessment/core/network/api_endpoints.dart';
import 'package:assessment/features/notices/data/models/notice_feed_model.dart';

class NoticeRemoteDataSource {
  const NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticeFeedModel> fetchNotices() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.notices);
    return NoticeFeedModel.fromJson(response.data!);
  }

  Future<void> markAsRead(String id) =>
      _dio.post<void>(ApiEndpoints.markRead(id));

  Future<void> markAsUnread(String id) =>
      _dio.post<void>(ApiEndpoints.markUnread(id));

  Future<void> markAllAsRead() => _dio.post<void>(ApiEndpoints.readAll);
}
