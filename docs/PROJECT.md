# Notice 101: Project Overview

A single-screen school notice board in Flutter. Students see notices, unread ones stand out, tapping a notice expands it in place and marks it read straight away. A failed save rolls back with a Retry option.

## Status

| Area | Status |
|---|---|
| Project scaffold (pubspec, lint, entry point) | Done |
| Folder structure (`features/notices/{domain,data,presentation}`) | Done |
| Theme, palette, spacing, router, localisation files | Done (commit 1) |
| Data layer: mock API, DTO, repository | Done (commit 2) |
| Notices screen with states, read flow, rollback, persistence, category chips | Done (commit 3) |
| Localisation (English, Bangla), dark mode | Done (commit 3) |
| Search | Not planned |
| Screenshots, screen recording | To do by hand (needs a device) |

## Requirements covered

- Notices list on one screen, with All, Unread, Exams, Classes and General filters and an unread count
- Unread shown by bold title, "New" label and accent bar, not colour alone
- Tap to expand in place; marks read immediately
- Optimistic mark-as-read and Mark all read, both with rollback and a Retry snackbar
- Double-tap protection
- Read state survives app restart (local storage)
- Loading (skeleton, 500 ms mock delay by default), empty, error (with Retry) and unread-empty states
- Pull to refresh
- Bangla and English, light and dark mode
- Mock API only, no real keys

## Architecture

```
lib/
  app/                 router, theme, providers (composition root)
  core/                errors, debug flags, storage
  features/notices/
    domain/            entity, repository interface
    data/              mock API, DTO, repository implementation
    presentation/      screen, controller, widgets
```

- State: Riverpod (`AsyncNotifier` for the list, derived providers for badge and filter)
- Routing: go_router, single route
- Models: plain immutable Dart classes (no code generation)
- Networking: none; a fake API class reading a bundled JSON file
- Localisation: easy_localization
- Presentation never imports the data layer; wiring happens in `app/providers.dart`

## Debug switches

Set in `lib/core/debug/mock_flags.dart`:

| Flag | Effect |
|---|---|
| `loadDelay` | 500 ms by default; set to 5 s to verify the loading state |
| `forceEmpty` | Empty list, to verify the empty state |
| `failNextLoad` | Next load fails once, to verify the error state and Retry |
| `failNextSave` | Next save fails once, to verify rollback |

Turning off the internet does not affect a mock API, so the error state is triggered with `failNextLoad`.

## How to run

```bash
flutter pub get
flutter run
```

## Related documents

- `DESIGN.md`: colour, typography, spacing, components, states, accessibility
- `COMMITS.md`: commit plan and the prompts used for each step
- `../README.md`: key decisions, what was cut, AI usage log
