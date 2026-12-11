/// Debug switches for verifying states. All off by default, so the app
/// never fails at random.
class MockFlags {
  MockFlags._();

  /// How long the mock server takes to answer a load. 5 s, so the skeleton
  /// state is clearly visible.
  static Duration loadDelay = const Duration(seconds: 5);

  /// How long the mock server takes to answer a save.
  static Duration saveDelay = const Duration(milliseconds: 700);

  /// Return an empty list.
  static bool forceEmpty = false;

  /// Next load fails once, then resets.
  static bool failNextLoad = false;

  /// Next save fails once, then resets.
  static bool failNextSave = false;
}
