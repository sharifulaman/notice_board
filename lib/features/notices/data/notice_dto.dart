import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/notice.dart';
import '../models/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// One notice as the API sends it (snake_case JSON).
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String title,
    required String titleBn,
    required String body,
    required String bodyBn,
    required String category,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toEntity() => Notice(
    id: id,
    title: title,
    titleBn: titleBn,
    body: body,
    bodyBn: bodyBn,
    category: NoticeCategory.parse(category),
    publishedAt: publishedAt,
    isRead: isRead,
    link: link,
  );
}
