import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'mock_notice_api.dart';

class MockNoticeRepository implements NoticeRepository {
  MockNoticeRepository(this._api);
  final MockNoticeApi _api;

  @override
  Future<List<Notice>> fetchNotices() async {
    final now = DateTime.now();
    final dtos = await _api.getNotices();
    final list = dtos.map((d) => d.toEntity(now)).toList()
      ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    return list;
  }

  @override
  Future<void> setRead(Iterable<String> ids, {required bool isRead}) =>
      _api.setRead(ids, isRead: isRead);
}
