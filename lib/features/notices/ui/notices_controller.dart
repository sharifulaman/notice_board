import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/providers.dart';
import '../models/notice.dart';
import '../models/notice_category.dart';

part 'notices_controller.g.dart';

enum NoticeFilter {
  all('filter_all'),
  unread('filter_unread'),
  exams('filter_exams'),
  classes('filter_classes'),
  general('filter_general');

  const NoticeFilter(this.labelKey);
  final String labelKey;

  bool matches(Notice n) => switch (this) {
    all => true,
    unread => !n.isRead,
    exams => n.category == NoticeCategory.exams,
    classes => n.category == NoticeCategory.classes,
    general => n.category == NoticeCategory.general,
  };
}

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  @override
  Future<List<Notice>> build() => _load();

  Future<List<Notice>> _load() async {
    final fetched = await ref.read(noticeRepositoryProvider).fetchNotices();
    final stored = await ref.read(readStoreProvider).load();
    final deleted = await ref.read(readStoreProvider).loadDeleted();
    return [
      for (final n in fetched)
        if (!deleted.contains(n.id))
          stored.contains(n.id) ? n.copyWith(isRead: true) : n,
    ];
  }

  /// Pull to refresh. Keeps the current list if the refresh fails and
  /// returns false so the screen can show the error.
  Future<bool> refresh() async {
    final previous = state.value;
    try {
      state = AsyncData(await _load());
      return true;
    } catch (e, st) {
      if (previous == null) state = AsyncError(e, st);
      return false;
    }
  }

  void _setFlags(Map<String, bool> flags) {
    final list = state.value;
    if (list == null) return;
    state = AsyncData([
      for (final n in list)
        flags.containsKey(n.id) ? n.copyWith(isRead: flags[n.id]!) : n,
    ]);
  }

  Future<bool> markRead(String id) => _setRead(id, read: true);
  Future<bool> markUnread(String id) => _setRead(id, read: false);

  /// Optimistic read or unread. Returns false after rolling back on failure.
  Future<bool> _setRead(String id, {required bool read}) async {
    final pending = ref.read(pendingIdsProvider.notifier);
    final list = state.value;
    if (list == null || ref.read(pendingIdsProvider).contains(id)) return true;
    final target = list.where((n) => n.id == id);
    if (target.isEmpty || target.first.isRead == read) return true;

    final previous = {id: !read};
    pending.add([id]);
    _setFlags({id: read});
    try {
      final repo = ref.read(noticeRepositoryProvider);
      final store = ref.read(readStoreProvider);
      if (read) {
        await repo.markRead(id);
        await store.add([id]);
      } else {
        await repo.markUnread(id);
        await store.remove([id]);
      }
      return true;
    } catch (_) {
      _setFlags(previous);
      return false;
    } finally {
      pending.remove([id]);
    }
  }

  /// Optimistic delete. The notice goes back in place if the save fails.
  Future<bool> delete(String id) async {
    final list = state.value;
    if (list == null || ref.read(pendingIdsProvider).contains(id)) return true;
    final index = list.indexWhere((n) => n.id == id);
    if (index < 0) return true;
    final removed = list[index];

    state = AsyncData([...list]..removeAt(index));
    if (ref.read(expandedIdProvider) == id) {
      ref.read(expandedIdProvider.notifier).toggle(id);
    }
    try {
      await ref.read(noticeRepositoryProvider).deleteNotice(id);
      await ref.read(readStoreProvider).addDeleted(id);
      return true;
    } catch (_) {
      final current = state.value ?? const <Notice>[];
      if (!current.any((n) => n.id == id)) {
        state = AsyncData(
          [...current]..insert(index.clamp(0, current.length), removed),
        );
      }
      return false;
    }
  }

  /// Optimistic mark-all-read with one snapshot of the unread ids.
  Future<bool> markAllRead() async {
    final list = state.value;
    if (list == null || ref.read(markAllRunningProvider)) return true;
    final ids = [
      for (final n in list)
        if (!n.isRead) n.id,
    ];
    if (ids.isEmpty) return true;

    ref.read(markAllRunningProvider.notifier).set(true);
    _setFlags({for (final id in ids) id: true});
    try {
      await ref.read(noticeRepositoryProvider).markAllRead();
      await ref.read(readStoreProvider).add(ids);
      return true;
    } catch (_) {
      _setFlags({for (final id in ids) id: false});
      return false;
    } finally {
      ref.read(markAllRunningProvider.notifier).set(false);
    }
  }
}

@Riverpod(keepAlive: true)
class PendingIds extends _$PendingIds {
  @override
  Set<String> build() => const {};
  void add(Iterable<String> ids) => state = {...state, ...ids};
  void remove(Iterable<String> ids) => state = {...state}..removeAll(ids);
}

@Riverpod(keepAlive: true)
class MarkAllRunning extends _$MarkAllRunning {
  @override
  bool build() => false;
  void set(bool v) => state = v;
}

@Riverpod(keepAlive: true)
class Filter extends _$Filter {
  @override
  NoticeFilter build() => NoticeFilter.all;
  void select(NoticeFilter f) => state = f;
}

@Riverpod(keepAlive: true)
class ExpandedId extends _$ExpandedId {
  @override
  String? build() => null;
  void toggle(String id) => state = state == id ? null : id;
}

@Riverpod(keepAlive: true)
int unreadCount(Ref ref) {
  final list = ref.watch(noticesControllerProvider).value ?? const [];
  return list.where((n) => !n.isRead).length;
}

@Riverpod(keepAlive: true)
List<Notice> visibleNotices(Ref ref) {
  final list = ref.watch(noticesControllerProvider).value ?? const [];
  final f = ref.watch(filterProvider);
  return list.where(f.matches).toList();
}
