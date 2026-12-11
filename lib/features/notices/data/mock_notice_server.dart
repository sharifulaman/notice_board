import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../core/debug/mock_flags.dart';

/// Fake server for Dio. Answers the four notice endpoints from
/// assets/data/notices.json. Read flags live in memory, so they reset on
/// restart; the app re-applies its local read store after each fetch.
///
/// Fails like a real server would: offline gives a connection error, and the
/// debug flags give a 500 once.
class MockNoticeServer implements HttpClientAdapter {
  MockNoticeServer({Future<bool> Function()? isOnline})
    : _isOnline = isOnline ?? _deviceOnline;

  final Future<bool> Function() _isOnline;
  List<Map<String, dynamic>>? _seed;
  final Map<String, bool> _read = {};
  final Set<String> _deleted = {};

  /// Browsers report online status unreliably (embedded previews often say
  /// offline), so on web the check is skipped. Use the debug menu there.
  static Future<bool> _deviceOnline() async {
    if (kIsWeb) return true;
    try {
      final r = await Connectivity().checkConnectivity();
      return !r.every((e) => e == ConnectivityResult.none);
    } catch (_) {
      return true; // cannot tell: do not block the app
    }
  }

  Future<List<Map<String, dynamic>>> _load() async => _seed ??= [
    for (final e in jsonDecode(
      await rootBundle.loadString('assets/data/notices.json'),
    ) as List)
      e as Map<String, dynamic>,
  ];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method == 'GET';
    await Future<void>.delayed(
      isGet ? MockFlags.loadDelay : MockFlags.saveDelay,
    );

    if (!await _isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }

    final path = options.uri.path;
    if (isGet && path == '/notices') {
      if (MockFlags.failNextLoad) {
        MockFlags.failNextLoad = false;
        return _json(500, {'error': 'server_error'});
      }
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      return _json(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': await _notices(unreadOnly: unreadOnly),
      });
    }

    if (!isGet && MockFlags.failNextSave) {
      MockFlags.failNextSave = false;
      return _json(500, {'error': 'server_error'});
    }

    if (!isGet && path == '/notices/read-all') {
      var updated = 0;
      for (final n in await _load()) {
        final id = n['id'] as String;
        if (_deleted.contains(id)) continue;
        if (!(_read[id] ?? n['is_read'] as bool)) updated++;
        _read[id] = true;
      }
      return _json(200, {'updated': updated});
    }

    final d = RegExp(r'^/notices/([^/]+)$').firstMatch(path);
    if (options.method == 'DELETE' && d != null) {
      final id = d.group(1)!;
      if (!(await _load()).any((n) => n['id'] == id)) {
        return _json(404, {'error': 'not_found'});
      }
      _deleted.add(id);
      return _json(200, {'id': id});
    }

    final m = RegExp(r'^/notices/([^/]+)/(read|unread)$').firstMatch(path);
    if (!isGet && m != null) {
      final id = m.group(1)!;
      if (!(await _load()).any((n) => n['id'] == id)) {
        return _json(404, {'error': 'not_found'});
      }
      final isRead = m.group(2) == 'read';
      _read[id] = isRead;
      return _json(200, {'id': id, 'is_read': isRead});
    }

    return _json(404, {'error': 'not_found'});
  }

  Future<List<Map<String, dynamic>>> _notices({
    required bool unreadOnly,
  }) async {
    if (MockFlags.forceEmpty) return const [];
    final now = DateTime.now().toUtc();
    final out = <Map<String, dynamic>>[];
    for (final n in await _load()) {
      if (_deleted.contains(n['id'])) continue;
      final isRead = _read[n['id']] ?? n['is_read'] as bool;
      if (unreadOnly && isRead) continue;
      out.add({
        for (final e in n.entries)
          if (e.key != 'minutes_ago') e.key: e.value,
        'is_read': isRead,
        'published_at': now
            .subtract(Duration(minutes: n['minutes_ago'] as int))
            .toIso8601String(),
      });
    }
    return out;
  }

  ResponseBody _json(int status, Map<String, dynamic> body) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}
