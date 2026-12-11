import 'notice.dart';

abstract interface class NoticeRepository {
  /// Throws [LoadFailure] when the list cannot be fetched.
  Future<List<Notice>> fetchNotices();

  /// Throws [SaveFailure] when the change cannot be saved.
  Future<void> setRead(Iterable<String> ids, {required bool isRead});
}
