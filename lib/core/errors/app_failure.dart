/// Failure shown to the UI. Carries no raw messages or codes.
sealed class AppFailure implements Exception {
  const AppFailure();
}

class LoadFailure extends AppFailure {
  const LoadFailure();
}

class SaveFailure extends AppFailure {
  const SaveFailure();
}
