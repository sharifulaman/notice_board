import 'notice.dart';

abstract interface class NoticeRepository {
  /// Throws [LoadFailure] when the list cannot be fetched.
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Throws [SaveFailure] when the change cannot be saved.
  Future<void> markRead(String id);

  /// Throws [SaveFailure] when the change cannot be saved.
  Future<void> markUnread(String id);

  /// Throws [SaveFailure] when the change cannot be saved.
  Future<void> markAllRead();

  /// Throws [SaveFailure] when the notice cannot be deleted.
  Future<void> deleteNotice(String id);
}
