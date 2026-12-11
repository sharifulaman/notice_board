import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required String title,
    required String titleBn,
    required String body,
    required String bodyBn,
    required NoticeCategory category,
    required DateTime publishedAt,
    required bool isRead,

    /// Optional attachment or web link.
    String? link,
  }) = _Notice;

  /// Text in the given language code ("bn" or anything else for English).
  String titleFor(String lang) => lang == 'bn' ? titleBn : title;
  String bodyFor(String lang) => lang == 'bn' ? bodyBn : body;
}
