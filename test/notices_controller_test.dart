import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/app/providers.dart';
import 'package:notice_board/core/errors/app_failure.dart';
import 'package:notice_board/features/notices/models/notice.dart';
import 'package:notice_board/features/notices/models/notice_category.dart';
import 'package:notice_board/features/notices/models/notice_repository.dart';
import 'package:notice_board/features/notices/ui/notices_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeRepo implements NoticeRepository {
  bool failSave = false;
  Completer<void>? gate;
  int saveCalls = 0;

  static final _now = DateTime(2026, 1, 1);
  final items = [
    for (var i = 1; i <= 3; i++)
      Notice(
        id: 'n$i',
        title: 'T$i',
        titleBn: 'T$i',
        body: 'B$i',
        bodyBn: 'B$i',
        category: i == 1 ? NoticeCategory.exams : NoticeCategory.general,
        publishedAt: _now.subtract(Duration(hours: i)),
        isRead: false,
      ),
  ];

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async => items;

  Future<void> _save() async {
    saveCalls++;
    await gate?.future;
    if (failSave) throw const SaveFailure();
  }

  @override
  Future<void> markRead(String id) => _save();

  @override
  Future<void> markUnread(String id) => _save();

  @override
  Future<void> deleteNotice(String id) async {
    if (failSave) throw const SaveFailure();
  }

  @override
  Future<void> markAllRead() => _save();
}

void main() {
  late FakeRepo repo;
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    repo = FakeRepo();
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    await container.read(noticesControllerProvider.future);
  });

  NoticesController ctrl() =>
      container.read(noticesControllerProvider.notifier);
  Notice find(String id) => container
      .read(noticesControllerProvider)
      .value!
      .firstWhere((n) => n.id == id);

  test('markRead is optimistic and persists', () async {
    repo.gate = Completer();
    final f = ctrl().markRead('n1');
    await Future<void>.delayed(Duration.zero);
    expect(find('n1').isRead, true, reason: 'flips before the save returns');
    expect(container.read(pendingIdsProvider), {'n1'});
    repo.gate!.complete();
    expect(await f, true);
    expect(container.read(pendingIdsProvider), isEmpty);
    expect(container.read(unreadCountProvider), 2);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('read_notice_ids'), ['n1']);
  });

  test('failed save rolls back and does not persist', () async {
    repo.failSave = true;
    expect(await ctrl().markRead('n1'), false);
    expect(find('n1').isRead, false);
    expect(container.read(unreadCountProvider), 3);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('read_notice_ids'), isNull);
  });

  test('double tap on the same notice saves once', () async {
    repo.gate = Completer();
    final a = ctrl().markRead('n1');
    final b = ctrl().markRead('n1');
    await Future<void>.delayed(Duration.zero);
    repo.gate!.complete();
    await Future.wait([a, b]);
    expect(repo.saveCalls, 1);
  });

  test(
    'markUnread flips a read notice back and clears the stored id',
    () async {
      await ctrl().markRead('n1');
      expect(await ctrl().markUnread('n1'), true);
      expect(find('n1').isRead, false);
      expect(container.read(unreadCountProvider), 3);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('read_notice_ids'), isEmpty);
    },
  );

  test('failed markUnread rolls back to read', () async {
    await ctrl().markRead('n1');
    repo.failSave = true;
    expect(await ctrl().markUnread('n1'), false);
    expect(find('n1').isRead, true);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('read_notice_ids'), ['n1']);
  });

  test('markAllRead rolls back every flag on failure', () async {
    repo.failSave = true;
    expect(await ctrl().markAllRead(), false);
    expect(container.read(unreadCountProvider), 3);
    expect(container.read(markAllRunningProvider), false);
  });

  test('markAllRead succeeds', () async {
    expect(await ctrl().markAllRead(), true);
    expect(container.read(unreadCountProvider), 0);
  });

  test('read state is re-applied after a refresh', () async {
    await ctrl().markRead('n2');
    await ctrl().refresh();
    expect(find('n2').isRead, true);
  });

  test('filters narrow the list', () {
    container.read(filterProvider.notifier).select(NoticeFilter.exams);
    expect(container.read(visibleNoticesProvider).map((n) => n.id), ['n1']);
    container.read(filterProvider.notifier).select(NoticeFilter.unread);
    expect(container.read(visibleNoticesProvider).length, 3);
  });

  test('delete removes the notice and keeps it gone after refresh', () async {
    expect(await ctrl().delete('n2'), true);
    List<String> ids() => container
        .read(noticesControllerProvider)
        .value!
        .map((n) => n.id)
        .toList();
    expect(ids(), ['n1', 'n3']);
    await ctrl().refresh();
    expect(ids().contains('n2'), false);
  });

  test('failed delete puts the notice back in place', () async {
    repo.failSave = true;
    expect(await ctrl().delete('n2'), false);
    final ids = container
        .read(noticesControllerProvider)
        .value!
        .map((n) => n.id)
        .toList();
    expect(ids, ['n1', 'n2', 'n3']);
  });
}
