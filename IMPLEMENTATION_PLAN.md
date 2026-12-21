# CalmCampus - Implementation Plan

> Working repo root: `test-app/` (layout A confirmed: work inside `test-app/`)  
> Flutter working folder: `test-app/Source-Code/` (all `flutter` commands run here)  
> Target platforms: Android & Web (Chrome)  
> Baseline audit: `BASELINE_AUDIT.md` committed (`f5663f2`, changelog `4a06333`) on `main`, pushed to `origin`.

## 1. Goal

Restated from the Problem Statement and Outcome:

- **Problem**: College students often avoid seeking counselling due to stigma, fear of being seen entering a counselling office, and complicated request flows.
- **Solution (`CalmCampus`)**: A confidential, offline-first Flutter app giving students stigma-free access to anonymous session bookings (campus counsellors and tele-therapists), private daily mood check-ins, curated stress and relationship resource libraries, and a discreet request flow using generated aliases instead of real identities.
- **Outcome**: Students can check in on their mood, browse practical support resources, and request or track anonymous counselling sessions discreetly - with no account creation or login required.

---

## 2. Screens & Navigation

Bottom navigation (`NavigationBar`, 5 destinations, concise labels):

| Tab | Route / Screen | Purpose (1 line) |
|---|---|---|
| **Home** | `HomeScreen` | Discreet hub showing a quick mood check-in shortcut, active anonymous request summary, featured resource, and instant helpline access. |
| **Book** | `BookingHubScreen` | Browse/filter campus counsellors and tele-therapists, submit a discreet anonymous session request, and manage saved requests (`My Requests`). |
| **Check-In** | `CheckInScreen` | Log a daily mood (1-5 scale, emotion tags, optional private note) and review mood history with a 7-day trend chart. |
| **Library** | `LibraryScreen` | Search, filter by topic (Stress, Relationships, Sleep, Study, Self-Care), bookmark, and read guided articles/exercises. |
| **Privacy** | `PrivacyScreen` | Manage anonymous alias code, Discreet Mode (neutral labels), theme mode (Light/Dark/System), campus crisis contacts, and local data wipe. |

Supporting screens / sheets:
- `AnonymousRequestSheet`: Step-by-step discreet request form (mode: In-person / Video / Audio / Text, preferred time slot, topic tag, optional note, alias auto-attached).
- `BookingConfirmationScreen`: Displays a non-identifying booking reference code (e.g., `CC-4829`), neutral summary, and discreet reminder tips.
- `ResourceDetailScreen`: Calm reading view for stress/relationship guides, key takeaways, bookmark toggle, and optional interactive breathing timer widget.
- `HelplineSheet`: Modal bottom sheet with immediate confidential campus/crisis helpline numbers (clearly labeled as sample/placeholder campus contacts where applicable).

---

## 3. Data Model & Offline-First Persistence

### Persistence Approach
- **Web + Android compatible**: Use a clean `LocalStore` interface implemented with `shared_preferences` storing JSON-serialized collections (plus `InMemoryStore` for fast, deterministic widget/unit tests). This guarantees 100% offline-first persistence on both Chrome web and Android without native SQLite WASM issues.
- **Zero personal identity stored**: Only a randomly generated alias (e.g., `Quiet Fern #482`) and short booking reference codes are persisted. No email, student ID, phone number, or login is required.

### Core Models (`lib/data/models/`)
- **`Counsellor`**: `id`, `displayName`, `role` (`campus` | `teleTherapist`), `specialties` (`List<String>`), `sessionModes` (`inPerson`, `video`, `audio`, `text`), `languages`, `nextAvailableLabel`, `availabilitySlots` (`List<String>`), `bio`, `verifiedBadge`.
- **`SessionRequest`**: `id`, `referenceCode`, `counsellorId`, `counsellorName`, `aliasCode`, `sessionMode`, `topic`, `timeSlotLabel`, `optionalNote`, `status` (`requested` | `confirmed` | `cancelled`), `createdAt`, `isDiscreetLabel`.
- **`MoodEntry`**: `id`, `score` (1-5), `moodLabel`, `tags` (`List<String>`), `note` (optional private text), `createdAt`.
- **`ResourceItem`**: `id`, `title`, `category` (`stress` | `relationships` | `sleep` | `academic` | `mindfulness`), `summary`, `readMinutes`, `keyTakeaways` (`List<String>`), `bodyParagraphs` (`List<String>`), `exerciseSteps` (optional guided exercise), `isFeatured`.
- **`PrivacySettings`**: `aliasCode`, `discreetModeEnabled` (replaces counselling terminology on cards with neutral labels like "Wellness Appointment"), `themeMode` (`system` | `light` | `dark`), `bookmarkedResourceIds` (`List<String>`).

### Seed Data (`lib/data/seed/`)
- Realistic offline seed catalog of **6 counsellors & tele-therapists** (mix of campus counsellors and tele-therapists covering stress, relationships, academic burnout, anxiety, and adjustment).
- **10+ curated resources** across stress management, healthy relationships, boundaries, sleep hygiene, exam anxiety, and grounding techniques.

---

## 4. Theme & Folder Structure

### Material 3 Theme (`lib/core/theme/`)
- **Light Theme**: Calm sage-teal primary (`#2E6F65`), muted seafoam secondary (`#4C8F85`), warm sand surface tint (`#F6F7F5`), crisp card containers (`#FFFFFF`), soft amber/coral accents for alerts without harsh reds.
- **Dark Theme**: Deep soothing slate-teal background (`#101615`), elevated card surface (`#182120`), gentle sage-mint primary (`#86CFC3`), accessible high-contrast text (`#E8EFEA`).
- **Typography**: Clean Material 3 type scale with generous line height for comfortable reading in the Resource Library and Check-In views.
- **Accessibility**: Minimum 48x48 touch targets, semantic labels, WCAG-friendly contrast in both light and dark modes.

### `Source-Code/lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   ├── app_strings.dart
│   │   └── nav_items.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── utils/
│       ├── code_generator.dart
│       └── date_formatters.dart
├── data/
│   ├── models/
│   │   ├── counsellor.dart
│   │   ├── mood_entry.dart
│   │   ├── privacy_settings.dart
│   │   ├── resource_item.dart
│   │   └── session_request.dart
│   ├── seed/
│   │   ├── seed_counsellors.dart
│   │   └── seed_resources.dart
│   └── storage/
│       ├── in_memory_store.dart
│       ├── local_store.dart
│       └── shared_prefs_store.dart
├── state/
│   ├── app_state.dart
│   ├── booking_controller.dart
│   ├── library_controller.dart
│   ├── mood_controller.dart
│   └── privacy_controller.dart
├── widgets/
│   ├── discreet_banner.dart
│   ├── empty_state_view.dart
│   ├── helpline_sheet.dart
│   ├── mood_chip_selector.dart
│   └── section_header.dart
└── features/
    ├── home/
    │   └── home_screen.dart
    ├── booking/
    │   ├── anonymous_request_sheet.dart
    │   ├── booking_confirmation_screen.dart
    │   ├── booking_hub_screen.dart
    │   ├── counsellor_card.dart
    │   └── my_requests_view.dart
    ├── checkin/
    │   ├── checkin_screen.dart
    │   ├── mood_history_tile.dart
    │   └── mood_trend_card.dart
    ├── library/
    │   ├── library_screen.dart
    │   ├── resource_card.dart
    │   └── resource_detail_screen.dart
    └── privacy/
        └── privacy_screen.dart
```

---

## 5. Milestones & Screenshot Plan

Each milestone is a single working, verified, commit-ready increment (2 commits per checkpoint via `commit-progression-changelog-builder`: primary commit + `docs(changelog): record progression for <hash>` commit + push to `origin`).

| Milestone | Scope / What It Delivers | Screenshot (`assets/screenshots/`) |
|---|---|---|
| **M1 - Foundation & Shell** | Material 3 light & dark themes, models, `LocalStore` + `SharedPrefsStore`, seeded data, `AppState`, and 5-tab `NavigationBar` shell with working navigation and placeholder tab surfaces. | `01-home-shell.png` |
| **M2 - Discreet Home Dashboard** | Full `HomeScreen` with alias greeting, quick mood check-in bar, active anonymous appointment card (respects Discreet Mode labels), featured resource card, and `HelplineSheet`. | `02-home-dashboard.png` |
| **M3 - Anonymous Booking Flow** | `BookingHubScreen` with counsellor/tele-therapist filters (All / Campus / Tele-therapy / specialty), `AnonymousRequestSheet`, generated reference code confirmation screen, and `My Requests` list with cancel action persisted locally. | `03-anonymous-booking.png` |
| **M4 - Mood Check-In & History** | `CheckInScreen` with 1-5 mood selector, emotion tags, optional private note, instant local save, recent history list, delete entry option, and custom 7-day mood trend bar/line card. | `04-mood-checkin.png` |
| **M5 - Resource Library & Reader** | `LibraryScreen` with live search, category filter chips (Stress, Relationships, Sleep, Academic, Mindfulness), bookmarking persisted locally, and `ResourceDetailScreen` with takeaways and guided grounding/breathing timer. | `05-resource-library.png` |
| **M6 - Privacy, Discreet Mode & Polish** | `PrivacyScreen` with alias regeneration, Discreet Mode toggle (neutralizes sensitive labels across the app), Light/Dark/System theme toggle, campus crisis resources list, "Clear All Local Data" confirmation flow, and UI/accessibility polish. | `06-privacy-settings.png` |

---

## 6. Verification Strategy (Every Milestone)

After every milestone (M1-M6):
1. Run `flutter analyze` inside `test-app/Source-Code/` -> **0 errors** (real output pasted).
2. Run `flutter test` inside `test-app/Source-Code/` -> **all tests passing** (real output pasted).
   - Unit tests: JSON round-trip serialization, alias/reference code generator, controller logic with `InMemoryStore` (booking creation/cancel, mood check-in persistence & trend math, library search/filter/bookmarks, privacy reset & discreet toggle).
   - Widget tests: tab navigation, discreet label toggle, booking request flow, mood check-in submission, resource reader & bookmarking.
3. Run `flutter run -d chrome --web-port=8080` from `test-app/Source-Code/`, verify visually, and capture the milestone screenshot to `test-app/assets/screenshots/NN-short-name.png` (or explicitly report `"screenshot not captured"` if capture fails).
4. Ask `"Commit these files?"` and commit via the `commit-progression-changelog-builder` workflow (primary commit + separate `docs(changelog): record progression for <hash>` commit + push to `origin`).

*(Release step / Step 5 will run final `flutter analyze`, `flutter test`, `flutter build apk --release`, `flutter build appbundle --release`, copy artifacts to `apk/calm_campus-1.0.0.apk` and `.aab`, and run `setup\keylogger\Windows\check.ps1`.)*

---

## 7. Risks & Open Questions

1. **Flutter SDK (resolved for this workspace)**: Flutter is installed at `C:\src\flutter` (`Flutter 3.50.3`, Dart `3.14.3`, stable). `C:\src\flutter\bin` was added to the user PATH. Step 3 (`flutter create`), Step 4 (`analyze` / `test` / Chrome run), and Step 5 (APK/AAB builds) can proceed using this install.
2. **`adb` is still missing from `PATH`** (Android platform-tools not installed/configured). Chrome web preview/screenshots can proceed; Android device/emulator build verification requires adb/platform-tools setup.
3. **Git / layout (confirmed)**:
   - Working layout is **A**: work inside nested repo `test-app/` (branch `main`, `origin` = `https://github.com/SOCS-Elite-WR-2027/25BCS041.git`).
   - The outer folder `C:\Users\DELL\Desktop\mobile app\.git` exists but has no commits on `master`; it is not the active project repo for commits/pushes.
   - Baseline audit note was committed as `f5663f2` with changelog commit `4a06333` and pushed to `origin/main`.
4. **Discreet Mode scope**: Proposed implementation includes generated anonymous aliases, neutral wording when Discreet Mode is on, no login, and a one-tap "Clear All Local Data" control. **Open question**: Do you also want an optional 4-digit local PIN lock gate on app launch?
5. **Simulated backend**: Since no backend/tele-therapy video service is specified, session bookings, counsellor schedules, and confirmation codes run offline-first with realistic local data. Helpline numbers will be clearly marked as sample/configurable campus placeholders.
6. **Commit workflow gate**: Per standing rules, the agent will stop after each checkpoint and wait for confirmation before staging, committing, or pushing. Step 2 is now awaiting explicit approval before any app code is written.

## 8. Step 2 Approval Gate

- This revised plan incorporates the requested updates (layout A confirmed, Flutter installed/path recorded, baseline audit commit recorded).
- **No app code will be written until you explicitly approve this plan.**
- After approval, Step 3 will confirm `origin`, ask before overwriting anything in `test-app/Source-Code/`, scaffold the Flutter project, and then checkpoint for commit.
