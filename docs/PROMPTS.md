# AI Prompt Log

Every prompt given to Claude Code, in order, one per line. Prompts are written up in plain English: pasted assignment text is summarised, and screenshots are described instead of attached. Planning prompts from before this log are also in `docs/COMMITS.md`.

## Phase 1: Understanding the brief

1. Pasted the goal and design direction (calm, clear, scannable; unread obvious, read fades; palette #0891B2, #E6F6FA, #0F2530, #E5484D). Asked: check the full file against the requirements.
2. Pasted the loading, empty and error state checks (5 s skeleton, empty by removing the mock response, error by going offline). Asked: check that everything is covered.
3. Pasted the UI/UX requirements (unread not by colour alone, expand in place, instant badge countdown, kind rollback with Retry, pull to refresh, skeletons, "You're all caught up").
4. Pasted the must-haves (repository + mock API with a 5 s delay, All/Unread chips and badge, optimistic mark-read and mark-all with rollback, double-tap protection, expand in place, persistence).
5. Pasted the bonus items (category chips, swipe to mark with undo, attachment chip).
6. Pasted the data, stack and deliverables rules (12 bilingual notices, debug switch, riverpod_annotation, go_router, dio, freezed, feature folders, easy_localization, README, prompt log, screenshots) and the four mock endpoints.
7. Asked: what needs to be implemented, as a list.
8. Asked: implement it.

## Phase 2: Project analysis and the 3 commits

9. Asked: analyse the whole project and the three docs (`PROJECT.md`, `COMMITS.md`, `DESIGN.md`) against the requirements, show exactly 3 commits (not many), commit the docs too, and check that every requirement is complete. Attached the wireframes.
10. Said yes to fixing the doc problems and building the Flutter project.

## Phase 3: UI fixes from the wireframes

11. Asked: use light mode, not dark; add an English / Bangla toggle button; show notice icons; make it responsive for all devices; make the loading, empty, error and "Couldn't mark as read" screens match the wireframes.
12. Reported that files were not showing in the Changes section.
13. Asked: resolve the merge conflicts.
14. Asked: stop, and show exactly 3 commits with no merge commit.
15. Asked: fix the loading page so it shows the skeleton for 5 s, show "Couldn't load notices" on a load error, and use the same icons and design as the wireframes.
16. Asked (do not push): add an in-place loader when a notice opens, make the "New" status match the design, match the design font, and make the icons colourful.
17. Asked: remove "Save fails (rollback)" from the debug menu.
18. Reported that the Empty screen showed no icon.

## Phase 4: Build and release

19. Asked: how to build the app, with instructions, and how to keep the app small.
20. Asked: what app name and logo are used when the app is built.
21. Asked: name the app "Notice Board", not "Notice 101".
22. Pasted the Android release build error (NDK 28.2 not found). Asked: why does it show this error.
23. Asked: how was it solved.

## Phase 5: Features and cleanup

24. Asked: add delete when a notice is long-pressed.
25. Asked: when the app is reloaded with no internet, show an update-status error (referred to 10minuteschool.com as an example).
26. Asked: does the project reuse widgets or make each widget separately.
27. Asked: do the refactor with reusable widgets and remove all unwanted files.
28. Asked: keep `flutter analyze` clean and code formatted; README with run steps, key decisions, cuts and more-time items; and an AI usage log with all prompts listed one by one and organised, not copied word for word.
