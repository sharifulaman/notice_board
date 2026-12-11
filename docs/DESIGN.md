# Notice Board: Design System

Mood: calm, clear, scannable. Unread items are obvious at a glance. Read items fade back without becoming hard to read.

## 1. Colour

### Core palette (from brief)

| Token | Hex | Use |
|---|---|---|
| `primary` | `#0891B2` | Fills: selected chip, Retry button, unread bar, icon accents |
| `primaryText` | `#0E7490` | Small text links such as "Mark all read" |
| `tint` | `#E6F6FA` | Empty-state circle, selected surface, pressed state |
| `ink` | `#0F2530` | Primary text, snackbar background |
| `danger` | `#E5484D` | Error and warning icons only, not small text |

### Extended neutrals

| Token | Hex | Use |
|---|---|---|
| `surface` | `#FFFFFF` | Screen and card background |
| `border` | `#D6DEE3` | Card and chip outlines |
| `mutedText` | `#5B6B73` | Read notice title and meta |
| `skeleton` | `#E3E9ED` | Loading placeholder blocks |

### Dark mode

| Token | Hex | Use |
|---|---|---|
| `darkSurface` | `#0B1A22` | Screen background |
| `darkCard` | `#13293A` | Card background |
| `darkPrimary` | `#22B8D6` | Accent fills and text on dark |
| `darkText` | `#E6F6FA` | Primary text |
| `darkMutedText` | `#9FB3BD` | Read notice text |
| `darkDanger` | `#FF8A8F` | Retry action on dark snackbar |

### Contrast rules

- Body text: at least 4.5:1 against its background.
- Large or bold text: at least 3:1.
- `#0891B2` is not used for small text on white.
- `#E5484D` is not used for text on white.
- Read items use `mutedText`, not reduced opacity, so they stay readable.

### Semantic mapping

| Meaning | Light | Dark |
|---|---|---|
| Unread accent bar | `primary` | `darkPrimary` |
| Unread pill background | `primary` | `darkPrimary` |
| Unread pill text | white | `darkSurface` |
| Read title | `mutedText` | `darkMutedText` |
| Error icon | `danger` | `darkDanger` |
| Snackbar background | `ink` | `#1C3A4A` |
| Snackbar text | white | `darkText` |
| Snackbar action (Retry) | `#FFB24D` (orange, as in the wireframe) | `darkDanger` |

The snackbar Retry is orange, as in the wireframe.

## 2. Typography

| Role | Size | Weight | Line height |
|---|---|---|---|
| Screen title | 24 | 700 | 30 |
| Card title (unread) | 16 | 700 | 22 |
| Card title (read) | 16 | 500 | 22 |
| Card body (expanded) | 15 | 400 | 24 |
| Meta (time, category) | 12 | 400 | 16 |
| Chip label | 13 | 500 | 18 |
| Pill label ("New") | 11 | 700 | 14 |
| Snackbar text | 14 | 500 | 20 |

- Font: Inter for English, Noto Sans Bengali for Bangla, loaded at runtime with `google_fonts` (system font offline).
- Bangla body uses line height 24 so vowel signs do not clip.
- No text below 12.

## 3. Spacing and shape

Base unit: 4.

| Token | Value | Use |
|---|---|---|
| `xs` | 4 | Gap between title and meta |
| `sm` | 8 | Gap inside chips, pill padding |
| `md` | 12 | Card inner gap, gap between cards |
| `lg` | 16 | Screen horizontal padding, card padding |
| `xl` | 24 | Section gap, empty-state spacing |

| Shape | Radius |
|---|---|
| Card | 14 |
| Chip, button | 999 (pill) |
| "New" pill | 6 |
| Snackbar | 10 |

Tap targets: at least 48 × 48 dp.

## 4. Components

### 4.1 Notice card

Anatomy: leading coloured Material icon in a tint square (megaphone Exams, camera Classes, document General; not emoji, which web may not render), title, meta line, trailing bold "New" text when unread.

| State | Look |
|---|---|
| Unread | Bold title and a bold "New" label in `primaryText` |
| Read | Medium title in `mutedText`, faded icon, no "New" label |
| Pending (save in flight) | Three grey skeleton bars under the card until the save returns, then the body shows |
| Expanded | Full body shown under meta, `AnimatedSize` 200 ms |
| Pressed | `tint` background |

Unread does not rely on colour: bold title and the "New" text.

Semantics label: `"Unread notice: <title>, <time>, <category>"` or `"Read notice: ..."`.

### 4.2 Filter chips

- Row: All, Unread (count), Exams, Classes, General.
- Selected: filled `primary`, white text.
- Unselected: `border` outline, `ink` text.
- Horizontal scroll if the row overflows. Never wrap to two lines.

### 4.3 Buttons

- Retry: filled `primary` pill, white text, 40 dp high.
- Mark all read: text button in `primaryText`. While running, show a spinner and disable it.

### 4.4 Skeleton

- Five cards with grey `skeleton` blocks in the same shape as a real card.
- Static blocks are enough. Shimmer is optional.

### 4.5 Empty state

- Circle 96 dp in `tint`, megaphone icon in `primary`.
- Title: "No notices yet" (bold, 18).
- Subtitle: "New notices from your school show up here" (`mutedText`, 14).

### 4.6 Error state

- Circle 96 dp in a pale red tint (`#FBE3E4`), warning icon in `danger`.
- Title: "Couldn't load notices".
- Subtitle: "Check your connection and try again."
- Retry button below.

### 4.7 Unread empty state

- Same layout as the empty state, with a check icon in `primary`.
- Title: "You're all caught up".

### 4.8 Snackbar (save failed)

- Background `ink` (light) or `#1C3A4A` (dark). Radius 10. Floating, 16 dp from edges.
- Text: "Couldn't mark as read". No error codes, no raw messages.
- Action: "Retry".
- Auto-dismiss after 6 s.

## 5. Screens

### 5.1 Notices (list)

- App bar: "Notices" (24, bold) on the left, "Mark all read" on the right.
- Chip row under the app bar, 16 dp horizontal padding.
- List: 16 dp horizontal padding, 12 dp between cards.
- Pull to refresh uses the Material indicator in `primary`.

### 5.2 Notice opened (in place)

- The tapped card expands and shows the full body.
- Other cards collapse. Only one is expanded at a time.

### 5.3 Save failed

- Card returns to unread (bar, pill, bold title).
- Badge count goes up by one.
- Snackbar with Retry appears at the bottom.

## 6. Motion

| Motion | Duration | Curve |
|---|---|---|
| Card expand / collapse | 200 ms | ease-out |
| Chip selection | 150 ms | ease-out |
| Unread to read | 200 ms (colour and weight) | ease-out |
| Snackbar | Material default | — |

When the system "reduce motion" setting is on, skip the expand animation.

## 7. Accessibility

- Every card has a semantics label with its read or unread status.
- Unread status uses text and shape, not colour alone.
- Tap targets at least 48 dp.
- Layout must not break at 1.3× system text scale.
- Bangla and English both checked for clipping.
- Focus order follows the visual order: app bar, chips, list.

## 8. Layout rules

- Screen padding: 16 dp horizontal, 16 dp top below the app bar.
- No hard-coded `EdgeInsets` in widgets. Read from `AppSpacing`.
- Colours come only from the theme (`ThemeExtension<NoticeColors>`), never from inline `Color(0x...)`.

## 9. Theme implementation map

| Design token | Flutter location |
|---|---|
| Palette | `lib/app/theme/app_colors.dart` |
| Spacing and radius | `lib/app/theme/app_spacing.dart` |
| Semantic colours | `lib/app/theme/notice_colors.dart` (ThemeExtension) |
| Text styles and ThemeData | `lib/app/theme/app_theme.dart` |

## 10. Checklist before screenshots

- [ ] Unread and read are distinct in greyscale
- [ ] Bangla text not clipped at default and 1.3× scale
- [ ] Dark mode contrast checked on every state
- [ ] Snackbar Retry readable in both themes
- [ ] Empty, error, unread-empty and skeleton screens match this file
- [ ] No hard-coded colours or padding in widgets
