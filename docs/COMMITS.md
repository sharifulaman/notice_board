# Commit Plan and Prompt Log

Three meaningful commits, in order. Each commit is one working step. The app must analyse clean and run after each one.

Status key: **Done** = in the working tree now. **Planned** = not yet built.

---

## Commit 1: Project setup

**Status:** Done.

**Message:**

```
chore: scaffold project with theme, router and localisation

Set up the Flutter project with the folder structure from the brief
(features/notices/{models,data,ui}) so screens and data
can be developed separately. Add the palette, ThemeExtension for
semantic colours, go_router with one route, and easy_localization
with English and Bangla files. Read the palette from one file so
no widget hard-codes colours.
```

**Files:**
- `docs/` (PROJECT.md, DESIGN.md, COMMITS.md)
- `pubspec.yaml`, `analysis_options.yaml`
- `lib/main.dart`
- `lib/app/theme/app_colors.dart`, `app_spacing.dart`, `app_theme.dart`, `notice_colors.dart`
- `lib/app/router.dart`
- `assets/l10n/en.json`, `assets/l10n/bn.json`

**Why first:** no business logic, so it can be reviewed on its own.

---

## Commit 2: Data layer

**Status:** Done.

**Message:**

```
feat(notices): add domain model, mock API and repository

Add the Notice entity, the NoticeRepository interface and a mock API
that answers after a configurable delay. Failures are off by default
and only happen when a debug flag is set, so the app never fails at
random. The repository maps DTOs to entities so the screen never
sees JSON shapes.
```

**Files:**
- `lib/features/notices/models/notice.dart`, `notice_category.dart`, `notice_repository.dart`
- `lib/features/notices/data/notice_dto.dart`, `mock_notice_api.dart`, `mock_notice_repository.dart`
- `lib/features/notices/data/assets/notices.json` (12 notices: 5 from brief, 7 added)
- `lib/core/debug/mock_flags.dart`
- `lib/core/errors/app_failure.dart`

**Why second:** UI can be built on a working data source, and this layer can be checked without any screen.

---

## Commit 3: Notices feature

**Status:** Done. This is the largest commit. Put the detail in the body.

**Message:**

```
feat(notices): list screen with states, read flow, rollback and persistence

Add the notices controller (AsyncNotifier) and the list screen.

- Optimistic mark-as-read on open. The old value is stored first,
  so a failed save restores it and shows a snackbar with Retry.
- Mark all read follows the same rule with one snapshot of all flags.
- A pendingIds set blocks double taps on the same notice.
- Filter chips (All, Unread, Exams, Classes, General) with the unread count.
- Bangla and English strings, light and dark themes.
- Loading, empty, error and unread-empty states.
- Pull to refresh.
- Expand in place, one card open at a time.
- Read state saved with shared_preferences and applied after each
  fetch, because the mock API resets on restart.
```

**Files:**
- `lib/features/notices/ui/notices_screen.dart`
- `lib/features/notices/ui/notices_controller.dart`
- `lib/features/notices/ui/widgets/notice_card.dart`, `notice_card_skeleton.dart`, `filter_chips.dart`, `state_layout.dart`, `empty_view.dart`, `error_view.dart`, `unread_empty_view.dart`
- `lib/core/storage/read_store.dart`
- `lib/app/providers.dart` (wires repository to controller)
- `README.md`, `test/`

**Why one commit:** these pieces only work together. Splitting them would leave commits that do not run.

---

## Scope

Exactly three commits. Dark mode, Bangla, chips and the README ship inside them, not as extra commits.

---

## Commit message rules used

- Subject starts with `chore` or `feat`. Keep it short; the body carries the detail.
- The body says **why**, not only what.
- No vague messages such as `update` or `fix bug`.
- Commits that the AI helped write carry the trailer below, so the history is honest about AI use:

```
Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
```

---

## Prompt log per commit

The brief requires every prompt in the README. This table shows which prompts led to which commit.

| Commit | Prompts used |
|---|---|
| Planning (before commit 1) | 1. "Analyse this assessment brief and produce a full markdown analysis with gaps, architecture and a build plan." 2. "Explain this assessment in Bangla: what the app does, the stack, and what to submit." 3. "Which state management should I use for this app, and what extra features should I add without overloading the scope? Give a short markdown file." |
| Commit 1 | 0. "Analyse the full project against the requirements and show exactly 3 commits, with the md files committed." 4. "Give me the project name options and a flutter create command." 5. "Design md file: palette, typography, spacing, components, states, dark mode and accessibility." 6. "Create the Flutter project structure with pubspec, lint rules and entry point." |
| Commit 2 | 9. "Fix the docs and build the project: add the domain model, mock API, DTO, repository and debug flags." |
| Commit 3 | 10. "Build the notices controller with optimistic read, rollback, double-tap protection and persistence, then the screen, states, chips, tests and README." |
| Docs | 7. "Make a README from the earlier decisions, add the AI prompts used, and keep it short and clear." 8. "Write the project overview, design file and commit plan, with the prompts per commit." |

Rule: add each prompt here on the day it is used. Do not write the log at the end from memory.
