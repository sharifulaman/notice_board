# Notice Board

A single-screen school notice board built with Flutter. Unread notices stand out. Tapping one opens it in place and marks it read at once. If the save fails, it rolls back and offers Retry.

All data is fictional and served by a built-in mock API. No server, no keys.

## Features

### Reading notices

- **Newest first.** Unread notices have a bold title, a "New" label and a full-colour icon. Read ones are lighter and faded, so unread is never shown by colour alone.
- **Open in place.** Tap a card to expand the full text. Tap again to collapse. There is no detail screen.
- **Attachment.** A notice with a link shows an Attachment chip. Tap it to open the link. (Sample links are fictional.)

### Read and unread

- **Mark read.** Tap a card. It updates at once (optimistic) and the Unread badge counts down. Double taps are blocked.
- **Swipe.** Swipe a card either way to toggle read or unread. The card springs back and a snackbar offers Undo.
- **Mark all read.** One tap, with rollback if the save fails.
- **Failed save.** The notice goes back to unread. A snackbar says "Couldn't mark as read" with Retry. No raw error is shown.

### Managing the list

- **Filters.** All, Unread (with count), Exams, Classes, General.
- **Delete.** Long-press a card and confirm. It is removed at once. If the save fails it comes back with a Retry snackbar. Deleted notices stay gone after a restart.
- **Pull to refresh.** Reloads the list and keeps your read state. If it fails (for example no internet), the old list stays and a message with Retry shows.

### App

- **States.** Loading skeletons, empty, error with Retry, and "You're all caught up" for Unread.
- **Languages.** English and Bangla (EN / বাং toggle). Notice text is bilingual too.
- **Theme.** Light and dark themes. Light is on by default (see Limits).
- **Persistence.** Read state survives an app restart (`shared_preferences`).

## Demo

- **Screenshots and video:** [Google Drive folder](https://drive.google.com/drive/folders/1Beyfdh3vxInWBRfhF9vlUgupziWsBPua?usp=sharing)

## Screenshots

Also in [`screenshots/`](screenshots/).

## Run

Requirements: Flutter (stable) with Dart 3.

```bash
flutter pub get
flutter run -d chrome     # or: -d windows, or an Android/iOS device
flutter test              # 20 tests
flutter analyze           # no issues
```

Generated files (`*.g.dart`, `*.freezed.dart`) are committed. Run `dart run build_runner build` only after you change annotated code.

## Build

```bash
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols
```

Output: `build/app/outputs/flutter-apk/` (about 14-18 MB per CPU type; install `app-arm64-v8a-release.apk` on most phones). Play Store: `flutter build appbundle --release`. App name: **Notice Board**. Icon source: `assets/icon/`, regenerate with `dart run flutter_launcher_icons`.

If the build says the NDK is missing, `android/app/build.gradle.kts` pins `ndkVersion` to the locally installed one. On Windows, `kotlin.incremental=false` in `android/gradle.properties` avoids a Kotlin cache error when the project and the Gradle cache are on different drives. The release APK is signed with the debug key; add your own keystore before publishing.

## See every state

The mock API answers loads after **5 seconds**, so the skeleton is visible on launch and on pull to refresh.

| State | How to trigger |
|---|---|
| Loading | Launch the app, or pull to refresh. |
| Empty | Bug icon (top right) > **Empty**. |
| Error + Retry | Bug icon > **Load error**, or turn the device offline (mobile and desktop), then tap Retry. |
| Save failed + rollback | Bug icon > **Next save fails**, then open a notice. |
| All caught up | Mark all read, then open the **Unread** filter. |

The bug icon appears in debug builds only. On web, the offline check is skipped because browsers report online status unreliably, so use the debug menu there.

## Mock API

A Dio adapter (`MockNoticeServer`) answers from `assets/data/notices.json` (12 notices, English and Bangla):

| Call | Returns |
|---|---|
| `GET /notices` | `{ server_time, notices: [...] }` |
| `GET /notices?filter=unread` | Same shape, unread only |
| `POST /notices/{id}/read` | `{ id, is_read: true }` |
| `POST /notices/{id}/unread` | `{ id, is_read: false }` (extra, used by swipe) |
| `POST /notices/read-all` | `{ updated: <count> }` |
| `DELETE /notices/{id}` | `{ id }` (extra, used by long-press delete) |

Read flags are kept in memory in the mock and also saved locally. Failures happen only through the debug switches, never at random.

## Project layout

```
lib/
  app/            providers (wiring), router, theme (colours, spacing, text)
  core/           failures, local read store, debug flags
  features/notices/
    models/       Notice (freezed), category, repository interface
    data/         DTO, Dio API, mock server, repository
    ui/           screen, controller (Riverpod), actions, snackbars,
                  widgets/ (one file per widget, shared SkeletonBar)
assets/           l10n (en, bn) and notices.json
test/             controller tests, mock server tests
docs/             PROJECT, DESIGN, COMMITS, PROMPTS, INTERVIEW_GUIDE.pdf
```

Screens never import the data layer. Only `app/providers.dart` wires it together.

## Key decisions

- **Riverpod with codegen** (`AsyncNotifier`). Badge and filter are derived from the list, so they cannot drift from it.
- **Optimistic update with a snapshot.** A failed save restores exactly the old value. Mark all uses one snapshot.
- **`pendingIds` set** blocks double taps per notice.
- **Disk write after a successful save**, so a rollback never leaves a wrong value on disk.
- **Dio + mock adapter.** Swapping in a real server means removing the adapter. Dio errors become `LoadFailure` or `SaveFailure`, so the UI never sees raw errors.
- **freezed** for `Notice` and `NoticeDto`. DTO and entity are separate so API changes stay out of the UI.
- **Unread is not shown by colour alone**: bold, "New" label and icon opacity, plus screen-reader labels.
- **Responsive**: content is centred with a 640 dp max width.

## Limits and cuts

- **Dark mode is off by default.** The theme exists, but `main.dart` forces light. Set `themeMode: ThemeMode.system` to follow the device.
- **Load delay:** 5 s, as most of the brief asked. One line said about 0.5 s. Change `MockFlags.loadDelay` for that.
- **Starter data:** the app uses its own 12 notices, not the 5-record sample from the brief.
- **Fonts** (Inter, Noto Sans Bengali) download at runtime through `google_fonts`. Offline on first run, the system font is used.
- **Swipe is not keyboard or screen-reader accessible** (tap still marks read; there is no accessible way to mark unread yet).
- **Not verified:** a manual run on a device, and Bangla at large text sizes. Only `flutter analyze` and `flutter test` were run.
- `analysis_options.yaml` ignores `deprecated_member_use`, because Flutter 3.50 deprecates `package:flutter/material.dart`.

## With more time

- Accessible alternative to swipe (custom semantics action or a menu).
- Widget tests for the card, snackbar and state views.
- Bundle the fonts. Check Bangla on a real device.
- Offline cache and a queue for failed saves.

## AI usage log

Tool: Claude Code. Every prompt, in order, written up in plain English.

### Phase 1: Understanding the brief

1. Pasted the goal and design direction (calm, clear, scannable; unread obvious, read fades; palette #0891B2, #E6F6FA, #0F2530, #E5484D). Asked: check the full file against the requirements.
2. Pasted the loading, empty and error state checks (5 s skeleton, empty by removing the mock response, error by going offline). Asked: check that everything is covered.
3. Pasted the UI/UX requirements (unread not by colour alone, expand in place, instant badge countdown, kind rollback with Retry, pull to refresh, skeletons, "You're all caught up").
4. Pasted the must-haves (repository + mock API with a 5 s delay, All/Unread chips and badge, optimistic mark-read and mark-all with rollback, double-tap protection, expand in place, persistence).
5. Pasted the bonus items (category chips, swipe to mark with undo, attachment chip).
6. Pasted the data, stack and deliverables rules (12 bilingual notices, debug switch, riverpod_annotation, go_router, dio, freezed, feature folders, easy_localization, README, prompt log, screenshots) and the four mock endpoints.
7. Asked: what needs to be implemented, as a list.
8. Asked: implement it.

### Phase 2: Project analysis and the 3 commits

9. Asked: analyse the whole project and the three docs (`PROJECT.md`,`DESIGN.md`) against the requirements, show exactly 3 commits (not many), commit the docs too, and check that every requirement is complete. Attached the wireframes.
10. Said yes to fixing the doc problems and building the Flutter project.

### Phase 3: UI fixes from the wireframes

11. Asked: use light mode, not dark; add an English / Bangla toggle button; show notice icons; make it responsive for all devices; make the loading, empty, error and "Couldn't mark as read" screens match the wireframes.
12. Reported that files were not showing in the Changes section.
13. Asked: resolve the merge conflicts.
14. Asked: stop, and show exactly 3 commits with no merge commit.
15. Asked: fix the loading page so it shows the skeleton for 5 s, show "Couldn't load notices" on a load error, and use the same icons and design as the wireframes.
16. Asked (do not push): add an in-place loader when a notice opens, make the "New" status match the design, match the design font, and make the icons colourful.
17. Asked: remove "Save fails (rollback)" from the debug menu.
18. Reported that the Empty screen showed no icon.

### Phase 4: Build and release

19. Asked: how to build the app, with instructions, and how to keep the app small.
20. Asked: what app name and logo are used when the app is built.
21. Asked: name the app "Notice Board", not "Notice 101".
22. Pasted the Android release build error (NDK 28.2 not found). Asked: why does it show this error.
23. Asked: how was it solved.

### Phase 5: Features and cleanup

24. Asked: add delete when a notice is long-pressed.
25. Asked: when the app is reloaded with no internet, show an update-status error (referred to 10minuteschool.com as an example).
26. Asked: does the project reuse widgets or make each widget separately.
27. Asked: do the refactor with reusable widgets and remove all unwanted files.
28. Asked: keep `flutter analyze` clean and code formatted; README with run steps, key decisions, cuts and more-time items; and an AI usage log with all prompts listed one by one and organised, not copied word for word.
