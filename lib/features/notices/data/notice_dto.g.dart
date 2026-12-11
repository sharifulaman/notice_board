// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeDto _$NoticeDtoFromJson(Map<String, dynamic> json) => _NoticeDto(
  id: json['id'] as String,
  title: json['title'] as String,
  titleBn: json['title_bn'] as String,
  body: json['body'] as String,
  bodyBn: json['body_bn'] as String,
  category: json['category'] as String,
  publishedAt: DateTime.parse(json['published_at'] as String),
  isRead: json['is_read'] as bool,
  link: json['link'] as String?,
);

Map<String, dynamic> _$NoticeDtoToJson(_NoticeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'title_bn': instance.titleBn,
      'body': instance.body,
      'body_bn': instance.bodyBn,
      'category': instance.category,
      'published_at': instance.publishedAt.toIso8601String(),
      'is_read': instance.isRead,
      'link': instance.link,
    };
