import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:assessment/features/notices/data/models/notice_model.dart';
import 'package:assessment/features/notices/domain/entities/notice_feed.dart';

part 'notice_feed_model.freezed.dart';
part 'notice_feed_model.g.dart';

@freezed
abstract class NoticeFeedModel with _$NoticeFeedModel {
  const factory NoticeFeedModel({
    required DateTime serverTime,
    required List<NoticeModel> notices,
  }) = _NoticeFeedModel;

  const NoticeFeedModel._();

  factory NoticeFeedModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedModelFromJson(json);

  NoticeFeed toEntity(Map<String, bool> storedReadStates) => NoticeFeed(
    serverTime: serverTime,
    notices: [
      for (final notice in notices)
        notice.toEntity(storedReadState: storedReadStates[notice.id]),
    ]..sort((a, b) => b.publishedAt.compareTo(a.publishedAt)),
  );
}
