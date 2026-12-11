import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/debug/mock_flags.dart';
import 'package:notice_board/core/errors/app_failure.dart';
import 'package:notice_board/features/notices/data/dio_notice_repository.dart';
import 'package:notice_board/features/notices/data/mock_notice_server.dart';
import 'package:notice_board/features/notices/data/notice_api.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late bool online;
  late Dio dio;
  late NoticeApi api;
  late DioNoticeRepository repo;

  setUp(() {
    MockFlags.loadDelay = Duration.zero;
    MockFlags.saveDelay = Duration.zero;
    MockFlags.forceEmpty = false;
    MockFlags.failNextLoad = false;
    MockFlags.failNextSave = false;
    online = true;
    dio = Dio(BaseOptions(baseUrl: 'https://mock.notices.local'))
      ..httpClientAdapter = MockNoticeServer(isOnline: () async => online);
    api = NoticeApi(dio);
    repo = DioNoticeRepository(api);
  });

  test('GET /notices returns 12 notices with Bangla text', () async {
    final all = await api.getNotices();
    expect(all.length, 12);
    expect(all.every((n) => n.titleBn.isNotEmpty && n.bodyBn.isNotEmpty), true);
  });

  test('some notices carry a link, others do not', () async {
    final all = await api.getNotices();
    expect(all.where((n) => n.link != null), isNotEmpty);
    expect(all.where((n) => n.link == null), isNotEmpty);
  });

  test('GET /notices?filter=unread returns only unread', () async {
    final unread = await api.getNotices(unreadOnly: true);
    expect(unread, isNotEmpty);
    expect(unread.every((n) => !n.isRead), true);
  });

  test('POST read marks one, read-all marks the rest', () async {
    final before = (await api.getNotices(unreadOnly: true)).length;
    await api.markRead('n1');
    expect((await api.getNotices(unreadOnly: true)).length, before - 1);
    expect(await api.markAllRead(), before - 1);
    expect(await api.getNotices(unreadOnly: true), isEmpty);
  });

  test('POST unread flips a read notice back to unread', () async {
    await api.markRead('n1');
    await api.markUnread('n1');
    final n1 = (await api.getNotices()).firstWhere((n) => n.id == 'n1');
    expect(n1.isRead, false);
  });

  test('load failure flag fails once, then recovers', () async {
    MockFlags.failNextLoad = true;
    await expectLater(repo.fetchNotices(), throwsA(isA<LoadFailure>()));
    expect(await repo.fetchNotices(), hasLength(12));
  });

  test('save failure flag fails once and changes nothing', () async {
    MockFlags.failNextSave = true;
    await expectLater(repo.markRead('n1'), throwsA(isA<SaveFailure>()));
    final n1 = (await repo.fetchNotices()).firstWhere((n) => n.id == 'n1');
    expect(n1.isRead, false);
  });

  test('offline gives a load failure, then works once back online', () async {
    online = false;
    await expectLater(repo.fetchNotices(), throwsA(isA<LoadFailure>()));
    online = true;
    expect(await repo.fetchNotices(), hasLength(12));
  });

  test('empty flag returns no notices', () async {
    MockFlags.forceEmpty = true;
    expect(await repo.fetchNotices(), isEmpty);
  });
}
