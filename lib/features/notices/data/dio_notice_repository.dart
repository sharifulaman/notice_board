import 'package:dio/dio.dart';

import '../../../core/errors/app_failure.dart';
import '../models/notice.dart';
import '../models/notice_repository.dart';
import 'notice_api.dart';

class DioNoticeRepository implements NoticeRepository {
  DioNoticeRepository(this._api);
  final NoticeApi _api;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final dtos = await _api.getNotices(unreadOnly: unreadOnly);
      return dtos.map((d) => d.toEntity()).toList()
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    } on DioException {
      throw const LoadFailure();
    } on TypeError {
      throw const LoadFailure();
    } on FormatException {
      throw const LoadFailure();
    }
  }

  @override
  Future<void> markRead(String id) async {
    try {
      await _api.markRead(id);
    } on DioException {
      throw const SaveFailure();
    }
  }

  @override
  Future<void> markUnread(String id) async {
    try {
      await _api.markUnread(id);
    } on DioException {
      throw const SaveFailure();
    }
  }

  @override
  Future<void> deleteNotice(String id) async {
    try {
      await _api.deleteNotice(id);
    } on DioException {
      throw const SaveFailure();
    }
  }

  @override
  Future<void> markAllRead() async {
    try {
      await _api.markAllRead();
    } on DioException {
      throw const SaveFailure();
    }
  }
}
