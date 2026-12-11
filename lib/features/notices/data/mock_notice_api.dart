import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../core/debug/mock_flags.dart';
import '../../../core/errors/app_failure.dart';
import 'notice_dto.dart';

/// Fake server. Read flags live in memory, so they reset on restart;
/// the app re-applies its local read store after each fetch.
class MockNoticeApi {
  List<NoticeDto>? _cache;
  final Map<String, bool> _readOverrides = {};

  Future<List<NoticeDto>> getNotices() async {
    await Future<void>.delayed(MockFlags.loadDelay);
    if (MockFlags.failNextLoad) {
      MockFlags.failNextLoad = false;
      throw const LoadFailure();
    }
    if (MockFlags.forceEmpty) return const [];
    final raw = _cache ??= (jsonDecode(
      await rootBundle.loadString('assets/data/notices.json'),
    ) as List)
        .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
        .toList();
    return [
      for (final d in raw)
        NoticeDto(
          id: d.id,
          title: d.title,
          body: d.body,
          category: d.category,
          minutesAgo: d.minutesAgo,
          isRead: _readOverrides[d.id] ?? d.isRead,
        ),
    ];
  }

  Future<void> setRead(Iterable<String> ids, {required bool isRead}) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (MockFlags.failNextSave) {
      MockFlags.failNextSave = false;
      throw const SaveFailure();
    }
    for (final id in ids) {
      _readOverrides[id] = isRead;
    }
  }
}
