import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/storage/read_store.dart';
import '../features/notices/data/dio_notice_repository.dart';
import '../features/notices/data/mock_notice_server.dart';
import '../features/notices/data/notice_api.dart';
import '../features/notices/models/notice_repository.dart';

part 'providers.g.dart';

/// Composition root: the only place that knows the data layer.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) =>
    Dio(BaseOptions(baseUrl: 'https://mock.notices.local'))
      ..httpClientAdapter = MockNoticeServer();

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) =>
    DioNoticeRepository(NoticeApi(ref.watch(dioProvider)));

@Riverpod(keepAlive: true)
ReadStore readStore(Ref ref) => ReadStore();
