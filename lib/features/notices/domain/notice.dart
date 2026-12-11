import 'notice_category.dart';

class Notice {
  const Notice({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.publishedAt,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final NoticeCategory category;
  final DateTime publishedAt;
  final bool isRead;

  Notice copyWith({bool? isRead}) => Notice(
        id: id,
        title: title,
        body: body,
        category: category,
        publishedAt: publishedAt,
        isRead: isRead ?? this.isRead,
      );
}
