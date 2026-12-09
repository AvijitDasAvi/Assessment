import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:assessment/features/notices/domain/entities/notice.dart';

part 'notice_feed.freezed.dart';

@freezed
abstract class NoticeFeed with _$NoticeFeed {
  const factory NoticeFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticeFeed;
}
