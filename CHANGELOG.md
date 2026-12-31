# Changelog

---

## [aaed0e6] - 2026-12-31 10:56:40 IST

- **Progression**: `eec8f89` --> `e39f09e` --> `aaed0e6`
- **Old Commit Hash**: `eec8f89`
- **New Commit Hash**: `aaed0e6`
- **Timestamp (IST)**: `2026-12-31 10:56:40 IST`
- **Commit Message**: `feat(onboarding): explain disaster safety and volunteer planning`

### Progression Summary
Updated the three onboarding slides in `onboarding_screen.dart` to focus on disaster safety and volunteer planning.
Slide 1 covers Disaster Safety First (checklists, emergency contacts, rapid response guides).
Slide 2 covers Volunteer Planning (response shifts, team roles, relief zone availability).
Slide 3 covers offline readiness, keeping the Skip, Next, and Get Started navigation buttons intact.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [eec8f89] - 2026-12-31 10:55:15 IST

- **Progression**: `f97e17f` --> `624e697` --> `eec8f89`
- **Old Commit Hash**: `f97e17f`
- **New Commit Hash**: `eec8f89`
- **Timestamp (IST)**: `2026-12-31 10:55:15 IST`
- **Commit Message**: `feat(ui): add animated shiftaid splash screen and onboarding flow`

### Progression Summary
Added `SplashScreen` with a blue gradient background, animated ShiftAid logo badge (fade + scale), tagline, and loading spinner.
Configured automatic navigation from `SplashScreen` to `OnboardingScreen` after a 2-second timer.
Added a 3-slide `OnboardingScreen` with skip/next/get-started controls that enters `MainShell`.
Updated `app.dart` to launch on `SplashScreen` and updated `test/widget_test.dart` to verify splash branding.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [f97e17f] - 2026-12-31 10:53:30 IST

- **Progression**: `d5f744f` --> `a636f6f` --> `f97e17f`
- **Old Commit Hash**: `d5f744f`
- **New Commit Hash**: `f97e17f`
- **Timestamp (IST)**: `2026-12-31 10:53:30 IST`
- **Commit Message**: `feat(ui): design modern blue-and-white responsive UI`

### Progression Summary
Designed a modern blue-and-white Material 3 theme (`app_theme.dart`) with updated typography, cards, app bar, and navigation bar styling.
Built responsive layouts across all four screens (`dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart`) using `LayoutBuilder` and `ConstrainedBox`.
Added attractive hero banner, icon badges, quick metric grid cards, shift planner form card, history empty-state card, and guide tip cards.
Updated `test/widget_test.dart` expectation from `RainWater` to `ShiftAid`.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [d5f744f] - 2026-12-31 10:51:00 IST

- **Progression**: `a95a8d8` --> `d5f744f`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `d5f744f`
- **Timestamp (IST)**: `2026-12-31 10:51:00 IST`
- **Commit Message**: `feat(setup): configure shiftaid flutter android project`

### Progression Summary
Configured the Flutter project in `Source-Code/` as **ShiftAid** (`com.example.shiftaid`).
Updated `pubspec.yaml`, Android `build.gradle.kts`, `AndroidManifest.xml`, and moved `MainActivity.kt` to `com.example.shiftaid`.
Updated `main.dart`, `app.dart`, and `test/widget_test.dart` to reference `ShiftAidApp` and `package:shiftaid/app.dart`.
Retained existing dependencies (`material_ui`, `shared_preferences`, `flutter_lints`, `flutter_launcher_icons`).

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---
