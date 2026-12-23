# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [3d7e701] - 2026-12-23 15:47:21 IST

- **Progression**: `6952272` --> `a52a495` --> `3d7e701`
- **Old Commit Hash**: `6952272` (changelog commit: `a52a495`)
- **New Commit Hash**: `3d7e701`
- **Timestamp (IST)**: `2026-12-23 15:47:21 IST`
- **Commit Message**: `fix(booking): clarify anonymous demo flow and pin submit action`

### Progression Summary
Clarified anonymous booking demo flow (no name/email/mobile/student ID). Pinned Submit discreet request so it stays visible on small screens; added confirmation details for how to attend/contact (demo vs real deployment); updated booking test. flutter analyze and flutter test passed.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed. No keylogger evidence could be cross-checked against commit 3d7e701 because no keystroke session log was recorded. No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [6952272] - 2026-12-22 12:33:46 IST

- **Progression**: `0ff9687` --> `13bcdeb` --> `6952272`
- **Old Commit Hash**: `0ff9687` (changelog commit: `13bcdeb`)
- **New Commit Hash**: `6952272`
- **Timestamp (IST)**: `2026-12-22 12:33:46 IST`
- **Commit Message**: `chore(assets): apply CalmCampus logo to launcher and web icons`

### Progression Summary
Applied the provided CalmCampus logo (assets/images.avif) as the Android launcher icon across mipmap densities and as web favicon/PWA icons.
Generated maskable web icons with safe padding for installable web app use; no Dart/UI code changed.
This was an asset-only branding update (no flutter analyze/test required).
Source logo included as assets/images.avif for traceability.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 6952272 because no keystroke session log was recorded.
The commit updates launcher/web icon assets and adds the source logo image, matching the requested branding change.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [0ff9687] - 2026-12-22 11:57:22 IST

- **Progression**: `48036dd` --> `c5a6ba6` --> `0ff9687`
- **Old Commit Hash**: `48036dd` (changelog commit: `c5a6ba6`)
- **New Commit Hash**: `0ff9687`
- **Timestamp (IST)**: `2026-12-22 11:57:22 IST`
- **Commit Message**: `docs(screenshots): add mobile web preview capture`

### Progression Summary
Added a real Chrome mobile-sized web preview screenshot of the CalmCampus home screen (localhost:8080) as an optional extra capture.
Captured with Chrome foreground confirmed (CalmCampus - Google Chrome) at 514x882; discarded earlier dark/blank mobile capture attempts.
No app code changed; this commit only adds the screenshot asset.
No tests/analyze required for this asset-only capture.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 0ff9687 because no keystroke session log was recorded.
The commit adds only the referenced screenshot 07-mobile-view.png and matches the requested mobile preview capture.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [48036dd] - 2026-12-22 11:06:45 IST

- **Progression**: `19ca6a5` --> `6f3f1b8` --> `48036dd`
- **Old Commit Hash**: `19ca6a5` (changelog commit: `6f3f1b8`)
- **New Commit Hash**: `48036dd`
- **Timestamp (IST)**: `2026-12-22 11:06:45 IST`
- **Commit Message**: `feat(m6): add privacy controls and discreet polish`

### Progression Summary
Added PrivacyScreen controls for Discreet Mode, local app-lock placeholder, theme selection, alias regeneration, crisis contacts, and clear-all-local-data confirmation with about/credits.
Added AppLockScreen and persisted appLockEnabled in settings/state; wired launch lock gate in app shell and added privacy/discreet widget tests.
Verified with flutter analyze (no issues) and flutter test (all passed); real Chrome capture saved to assets/screenshots/06-privacy-settings.png after confirming foreground.
Temporarily opened Privacy tab for capture then reverted initial tab to Home; discarded a bad blank CDP capture and restored 05-resource-library.png.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 48036dd because no keystroke session log was recorded.
The commit adds M6 privacy/discreet polish code plus the referenced screenshot 06-privacy-settings.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [19ca6a5] - 2026-12-22 10:12:01 IST

- **Progression**: `5e0a541` --> `79b7be6` --> `19ca6a5`
- **Old Commit Hash**: `5e0a541` (changelog commit: `79b7be6`)
- **New Commit Hash**: `19ca6a5`
- **Timestamp (IST)**: `2026-12-22 10:12:01 IST`
- **Commit Message**: `feat(m5): add resource library search and reader`

### Progression Summary
Added LibraryScreen with live search, category chips (Stress/Relationships/Sleep/Academic/Mindfulness), Saved filter, and bookmark-aware resource cards.
Added ResourceDetailScreen with takeaways, readable content, guided grounding/breathing steps, and a 1-minute start/pause/reset timer; wired Library tab and home resource entry.
Verified with flutter analyze (no issues) and flutter test (all passed); real Chrome window capture saved to assets/screenshots/05-resource-library.png (bad blank CDP capture discarded).
Temporarily opened Library for capture, reverted the initial tab to Home, and re-ran analyze/test; screenshot 05-resource-library.png documents M5.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 19ca6a5 because no keystroke session log was recorded.
The commit adds M5 resource library/reader code plus the referenced screenshot 05-resource-library.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [5e0a541] - 2026-12-22 09:34:22 IST

- **Progression**: `3081d6c` --> `4b09ee5` --> `5e0a541`
- **Old Commit Hash**: `3081d6c` (changelog commit: `4b09ee5`)
- **New Commit Hash**: `5e0a541`
- **Timestamp (IST)**: `2026-12-22 09:34:22 IST`
- **Commit Message**: `feat(m4): add mood check-in history and trend`

### Progression Summary
Added CheckInScreen with a 1-5 mood selector, emotion tags, optional private note, instant local save, recent history list, and delete action.
Added MoodTrendCard and MoodHistoryTile, shared mood options, and wired the Check-In tab; added mood check-in widget and MoodEntry JSON round-trip tests.
Verified with flutter analyze (no issues) and flutter test (all passed); real Chrome capture saved to assets/screenshots/04-mood-checkin.png after confirming Check-In tab content.
Temporarily opened Check-In for capture, reverted the initial tab to Home, and re-ran analyze/test; screenshot 04-mood-checkin.png documents M4.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 5e0a541 because no keystroke session log was recorded.
The commit adds M4 mood check-in code plus the referenced screenshot 04-mood-checkin.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [3081d6c] - 2026-12-22 00:58:02 IST

- **Progression**: `62bf5b8` --> `6aaf97e` --> `3081d6c`
- **Old Commit Hash**: `62bf5b8` (changelog commit: `6aaf97e`)
- **New Commit Hash**: `3081d6c`
- **Timestamp (IST)**: `2026-12-22 00:58:02 IST`
- **Commit Message**: `feat(m3): add anonymous booking flow and request management`

### Progression Summary
Added BookingHubScreen with All/Campus/Tele-therapy and specialty filters, CounsellorCard, AnonymousRequestSheet, and BookingConfirmationScreen with generated CC-#### reference codes.
Added MyRequestsView with locally persisted cancel action and wired the Book tab; added booking flow and SessionRequest JSON round-trip tests.
Verified with flutter analyze (no issues) and flutter test (all passed); real Chrome capture via DevTools saved to assets/screenshots/03-anonymous-booking.png after verifying the Book tab.
Temporarily opened the Book tab for capture, reverted the initial tab to Home, and re-ran analyze/test; screenshot 03-anonymous-booking.png documents M3.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 3081d6c because no keystroke session log was recorded.
The commit adds M3 anonymous booking code plus the referenced screenshot 03-anonymous-booking.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [62bf5b8] - 2026-12-22 00:40:33 IST

- **Progression**: `05c4040` --> `e901f9c` --> `62bf5b8`
- **Old Commit Hash**: `05c4040` (changelog commit: `e901f9c`)
- **New Commit Hash**: `62bf5b8`
- **Timestamp (IST)**: `2026-12-22 00:40:33 IST`
- **Commit Message**: `feat(m2): add offline data store and discreet home dashboard`

### Progression Summary
Added offline-first models, seed catalogue, LocalStore/SharedPrefsStore persistence, and AppState for aliases, moods, requests, bookmarks, Discreet Mode, and theme.
Wired the Home dashboard to show alias greeting, quick mood save, active request card, featured resource, and helpline sheet, with Privacy controls for alias/theme/discreet labels/data wipe.
Verified with flutter analyze (no issues) and flutter test (all passed); real Chrome capture saved to assets/screenshots/02-home-dashboard.png after confirming Chrome was foreground.
Screenshot 02-home-dashboard.png documents the working M2 Home dashboard; no fabricated or stale capture was used.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 62bf5b8 because no keystroke session log was recorded.
The commit adds M2 offline persistence/discreet dashboard code plus the referenced screenshot 02-home-dashboard.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [05c4040] - 2026-12-22 00:00:52 IST

- **Progression**: `e6eac4d` --> `8f19bc9` --> `05c4040`
- **Old Commit Hash**: `e6eac4d` (changelog commit: `8f19bc9`)
- **New Commit Hash**: `05c4040`
- **Timestamp (IST)**: `2026-12-22 00:00:52 IST`
- **Commit Message**: `feat(m1): add CalmCampus Material 3 shell and home hub`

### Progression Summary
Added Material 3 light/dark themes, app strings, five-tab NavigationBar shell, Home hub, placeholder tab surfaces, and a theme toggle.
Added shared_preferences dependency and updated the widget test to verify the shell renders.
Verified with flutter analyze (no issues), flutter test (all passed), and a real Chrome capture saved to assets/screenshots/01-home-shell.png.
Screenshot 01-home-shell.png shows the working Home hub and navigation shell for milestone M1.

### Keylogger Report
Checked setup/keylogger/Windows/logs/ during this checkpoint; only .gitkeep was present and no .log session file existed.
No keylogger evidence could be cross-checked against commit 05c4040 because no keystroke session log was recorded.
The commit adds M1 shell/theme code plus the referenced screenshot 01-home-shell.png and matches the requested milestone action.
No secrets, APK/AAB binaries, or fabricated logs were added.

---

## [e6eac4d] - 2026-12-21 23:21:00 IST

- **Progression**: `039f829` --> `54c704f` --> `e6eac4d`
- **Old Commit Hash**: `039f829` (changelog commit: `54c704f`)
- **New Commit Hash**: `e6eac4d`
- **Timestamp (IST)**: `2026-12-21 23:21:00 IST`
- **Commit Message**: `feat: scaffold CalmCampus Flutter project skeleton`

### Progression Summary
Scaffolded a Flutter project in `test-app/Source-Code/` for CalmCampus (Android/Web) with package `calm_campus`.
Added the planned `lib/` skeleton (core/data/state/widgets/features) plus a minimal Material 3 app entry and smoke test.
Verified the scaffold with `flutter analyze` (no issues) and `flutter test` (all passed) before committing.
Kept local machine config out of git by excluding `Source-Code/android/local.properties` from staged files.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` during this checkpoint; only `.gitkeep` was present and no `.log` session file existed.
No keylogger evidence could be cross-checked against commit `e6eac4d` because no keystroke session log was recorded.
The commit contains scaffold/skeleton files and a small smoke test consistent with the requested Step 3 action.
No secrets, APK/AAB binaries, screenshots, or fabricated logs were added.

---
## [039f829] - 2026-12-21 23:10:07 IST

- **Progression**: `f5663f2` --> `4a06333` --> `039f829`
- **Old Commit Hash**: `f5663f2` (changelog commit: `4a06333`)
- **New Commit Hash**: `039f829`
- **Timestamp (IST)**: `2026-12-21 23:10:07 IST`
- **Commit Message**: `docs: revise CalmCampus implementation plan`

### Progression Summary
Revised `IMPLEMENTATION_PLAN.md` to confirm layout A (work inside `test-app/`, Flutter commands in `test-app/Source-Code/`).
Recorded Flutter installed at `C:\src\flutter` (Flutter 3.50.3, Dart 3.14.3) and noted `adb` is still missing from PATH.
Documented baseline audit commits (`f5663f2` / `4a06333`) and added an explicit Step 2 approval gate before any app code.
Normalized plan text/paths for milestone and verification steps without changing the planned CalmCampus scope.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` during this checkpoint; only `.gitkeep` was present and no `.log` session file existed.
No keylogger evidence could be cross-checked against commit `039f829` because no keystroke session log was recorded.
The committed change is documentation-only (`IMPLEMENTATION_PLAN.md`) and matches the requested plan revision.
No secrets, APK/AAB binaries, screenshots, or fabricated logs were added.

---

## [f5663f2] - 2026-12-21 23:01:38 IST

- **Progression**: `067b642` --> `f5663f2`
- **Old Commit Hash**: `067b642`
- **New Commit Hash**: `f5663f2`
- **Timestamp (IST)**: `2026-12-21 23:01:38 IST`
- **Commit Message**: `docs: add baseline audit note`

### Progression Summary
Added `BASELINE_AUDIT.md` documenting the Step 1 CalmCampus template audit with no app code changes.
Recorded the confirmed working layout (nested `test-app/`, Flutter project in `test-app/Source-Code/`) and repo/remote state.
Captured tool-check results: git/python/opencode present, Flutter installed to `C:\src\flutter` (3.50.3), adb missing.
Noted risks/open items (confirm existing IMPLEMENTATION_PLAN.md reuse, Android tooling gap) without adding secrets or artifacts.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` at audit time; only `.gitkeep` was present and no `.log` session file existed.
No keylogger evidence could be cross-checked against commit `f5663f2` because no keystroke log was recorded.
The committed change is limited to `BASELINE_AUDIT.md` (documentation only), matching the requested baseline-audit action.
No secrets, APK/AAB binaries, or fabricated logs/screenshots were included in this checkpoint.

---

## [7433f85] - 2026-12-21 21:48:45 IST

- **Progression**: `0bc95d4` --> `7433f85`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `7433f85`
- **Timestamp (IST)**: `2026-12-21 21:48:45 IST`
- **Commit Message**: `first commit`

### Progression Summary
Added IMPLEMENTATION_PLAN.md defining the CalmCampus confidential, offline-first Flutter app for college students.
Outlined the 5-tab navigation shell (Home, Book, Check-In, Library, Privacy), supporting sheets, data models, and SharedPrefs-backed LocalStore.
Documented the Material 3 light/dark theme, Source-Code/lib/ structure, six screenshot-verified milestones (M1-M6), testing plan, and open risks.

### Keylogger Report
Checked setup/keylogger/Windows/logs/, which currently contains only .gitkeep with no session .log file recorded.
No keylog entries exist to cross-check against commit 7433f85 (IMPLEMENTATION_PLAN.md, +167 lines).
Start the keylogger in setup/keylogger/Windows/ before future coding sessions if session log verification is desired.

---











