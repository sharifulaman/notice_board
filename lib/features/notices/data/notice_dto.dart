import '../domain/notice.dart';
import '../domain/notice_category.dart';

class NoticeDto {
  const NoticeDto({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.minutesAgo,
    required this.isRead,
  });

  factory NoticeDto.fromJson(Map<String, dynamic> j) => NoticeDto(
        id: j['id'] as String,
        title: j['title'] as String,
        body: j['body'] as String,
        category: j['category'] as String,
        minutesAgo: j['minutesAgo'] as int,
        isRead: j['isRead'] as bool,
      );

  final String id, title, body, category;
  final int minutesAgo;
  final bool isRead;

  Notice toEntity(DateTime now) => Notice(
        id: id,
        title: title,
        body: body,
        category: NoticeCategory.parse(category),
        publishedAt: now.subtract(Duration(minutes: minutesAgo)),
        isRead: isRead,
      );
}
