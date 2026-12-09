import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:assessment/features/notices/domain/entities/localized_text.dart';
import 'package:assessment/features/notices/domain/entities/notice.dart';
import 'package:assessment/features/notices/domain/entities/notice_category.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

@freezed
abstract class NoticeModel with _$NoticeModel {
  const factory NoticeModel({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeModel;

  const NoticeModel._();

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  Notice toEntity({bool? storedReadState}) => Notice(
    id: id,
    category: NoticeCategory.fromKey(category),
    title: LocalizedText(en: titleEn, bn: titleBn),
    body: LocalizedText(en: bodyEn, bn: bodyBn),
    publishedAt: publishedAt,
    isRead: storedReadState ?? isRead,
    link: link,
  );
}
