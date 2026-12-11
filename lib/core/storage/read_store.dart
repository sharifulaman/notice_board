import 'package:shared_preferences/shared_preferences.dart';

/// Persists which notice ids the user has read. The mock API resets on
/// restart, so this is applied on top of every fetch.
class ReadStore {
  static const _key = 'read_notice_ids';

  static const _deletedKey = 'deleted_notice_ids';

  Future<Set<String>> loadDeleted() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_deletedKey) ?? const []).toSet();
  }

  Future<void> addDeleted(String id) async {
    final p = await SharedPreferences.getInstance();
    final set = (p.getStringList(_deletedKey) ?? const []).toSet()..add(id);
    await p.setStringList(_deletedKey, set.toList());
  }

  Future<Set<String>> load() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(_key) ?? const []).toSet();
  }

  Future<void> add(Iterable<String> ids) async {
    final p = await SharedPreferences.getInstance();
    final set = (p.getStringList(_key) ?? const []).toSet()..addAll(ids);
    await p.setStringList(_key, set.toList());
  }

  Future<void> remove(Iterable<String> ids) async {
    final p = await SharedPreferences.getInstance();
    final set = (p.getStringList(_key) ?? const []).toSet()..removeAll(ids);
    await p.setStringList(_key, set.toList());
  }
}
