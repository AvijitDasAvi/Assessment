import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';

@freezed
abstract class LocalizedText with _$LocalizedText {
  const factory LocalizedText({required String en, required String bn}) =
      _LocalizedText;

  const LocalizedText._();

  String resolve(String languageCode) =>
      languageCode == 'bn' && bn.isNotEmpty ? bn : en;
}
