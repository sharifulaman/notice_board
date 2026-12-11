import 'package:dio/dio.dart';

import 'notice_dto.dart';

/// Typed calls for the notices endpoints.
class NoticeApi {
  NoticeApi(this._dio);
  final Dio _dio;

  /// GET /notices, or GET /notices?filter=unread.
  Future<List<NoticeDto>> getNotices({bool unreadOnly = false}) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final list = res.data!['notices'] as List;
    return [
      for (final e in list) NoticeDto.fromJson(e as Map<String, dynamic>),
    ];
  }

  /// POST /notices/{id}/read.
  Future<void> markRead(String id) => _dio.post<void>('/notices/$id/read');

  /// POST /notices/{id}/unread.
  Future<void> markUnread(String id) => _dio.post<void>('/notices/$id/unread');

  /// DELETE /notices/{id}.
  Future<void> deleteNotice(String id) => _dio.delete<void>('/notices/$id');

  /// POST /notices/read-all. Returns how many notices were updated.
  Future<int> markAllRead() async {
    final res = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return res.data!['updated'] as int;
  }
}
