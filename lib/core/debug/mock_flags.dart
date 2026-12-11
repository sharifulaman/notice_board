/// Debug switches for verifying states. All off by default, so the app
/// never fails at random.
class MockFlags {
  MockFlags._();

  /// 500 ms by default; set to 5 s to verify the loading state.
  static Duration loadDelay = const Duration(milliseconds: 500);

  /// Return an empty list.
  static bool forceEmpty = false;

  /// Next load fails once, then resets.
  static bool failNextLoad = false;

  /// Next save fails once, then resets.
  static bool failNextSave = false;
}
