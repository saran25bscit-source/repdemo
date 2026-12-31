# Changelog

---

## [a1473a4] - 2026-12-31 13:25:30 IST

- **Progression**: `e22522a` --> `f0c5514` --> `a1473a4`
- **Old Commit Hash**: `e22522a`
- **New Commit Hash**: `a1473a4`
- **Timestamp (IST)**: `2026-12-31 13:25:30 IST`
- **Commit Message**: `fix(theme): remove unsupported CupertinoPageTransitionsBuilder for release build`

### Progression Summary
Installed Flutter 3.50.4 (`C:\src\flutter`) and Android SDK (`C:\Android\Sdk`).
Removed unsupported `CupertinoPageTransitionsBuilder` from `app_theme.dart` so `flutter build apk --release` compiles cleanly.
Built the **ShiftAid** release APK (`53.24 MB`) and copied it to `apk/shiftaid-1.0.0.apk`.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [e22522a] - 2026-12-31 12:25:30 IST

- **Progression**: `d45824e` --> `1603871` --> `e22522a`
- **Old Commit Hash**: `d45824e`
- **New Commit Hash**: `e22522a`
- **Timestamp (IST)**: `2026-12-31 12:25:30 IST`
- **Commit Message**: `chore(android): configure release build settings for APK generation`

### Progression Summary
Verified Android release configuration for **ShiftAid** (`com.example.shiftaid`), version `1.0.0+1`, launcher icon (`@mipmap/ic_launcher` / `flutter_launcher_icons`), and app label (`ShiftAid`).
Updated `Source-Code/android/app/build.gradle.kts` release buildType with explicit `isMinifyEnabled = false` and `isShrinkResources = false` for reliable APK generation.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [d45824e] - 2026-12-31 12:20:30 IST

- **Progression**: `aac1ade` --> `db90443` --> `d45824e`
- **Old Commit Hash**: `aac1ade`
- **New Commit Hash**: `d45824e`
- **Timestamp (IST)**: `2026-12-31 12:20:30 IST`
- **Commit Message**: `feat(ui): add smooth transitions, button polish, and reusable loader animation`

### Progression Summary
Added `ShiftAidLoader` (`widgets/shiftaid_loader.dart`) with a lightweight `TweenAnimationBuilder` scale-in animation for loading states.
Configured `FadeUpwardsPageTransitionsBuilder` for Android and refined `FilledButtonThemeData` and `OutlinedButtonThemeData` in `app_theme.dart`.
Wrapped tab switching in `MainShell` (`app.dart`) with a 220ms `AnimatedSwitcher` for smooth transitions.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [aac1ade] - 2026-12-31 12:18:15 IST

- **Progression**: `ae272ef` --> `9294ddb` --> `aac1ade`
- **Old Commit Hash**: `ae272ef`
- **New Commit Hash**: `aac1ade`
- **Timestamp (IST)**: `2026-12-31 12:18:15 IST`
- **Commit Message**: `feat(nav): update bottom navigation bar to Home, Volunteers, Planner, and Safety`

### Progression Summary
Updated `MainShell` bottom `NavigationBar` in `app.dart` to four primary tabs: **Home**, **Volunteers**, **Planner**, and **Safety**.
Preserved smooth state-keeping transitions using `IndexedStack` across all destinations.
Updated dashboard tab navigation callbacks to match the new tab order.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [ae272ef] - 2026-12-31 12:16:30 IST

- **Progression**: `8db6579` --> `2435248` --> `ae272ef`
- **Old Commit Hash**: `8db6579`
- **New Commit Hash**: `ae272ef`
- **Timestamp (IST)**: `2026-12-31 12:16:30 IST`
- **Commit Message**: `feat(settings): add user profile editing, theme selection, privacy, and logout`

### Progression Summary
Added `ProfileSettingsScreen` (`screens/profile_settings_screen.dart`) with profile editing (name and email persisted in `shared_preferences`).
Included a `SegmentedButton` for theme selection (`System`, `Light`, `Dark`), a privacy & local data dialog, and a logout confirmation flow wired to `AuthService.logout()`.
Added a **Profile & Settings** icon button to the `DashboardScreen` header.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [8db6579] - 2026-12-31 12:14:30 IST

- **Progression**: `39f6bd0` --> `959b006` --> `8db6579`
- **Old Commit Hash**: `39f6bd0`
- **New Commit Hash**: `8db6579`
- **Timestamp (IST)**: `2026-12-31 12:14:30 IST`
- **Commit Message**: `feat(offline): add local offline backup and restore service`

### Progression Summary
Added `OfflineStorageService` (`services/offline_storage_service.dart`) to preserve all ShiftAid data locally without internet access.
Supports creating and restoring local JSON backup snapshots across volunteers, shifts, tasks, assignments, preparedness checklist, and notification read states.
Added helpers to retrieve the last saved timestamp and stored record counts for each dataset.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [39f6bd0] - 2026-12-31 12:11:00 IST

- **Progression**: `4d757eb` --> `7e4b0c7` --> `39f6bd0`
- **Old Commit Hash**: `4d757eb`
- **New Commit Hash**: `39f6bd0`
- **Timestamp (IST)**: `2026-12-31 12:11:00 IST`
- **Commit Message**: `feat(analytics): add programs tracking dashboard with charts and progress indicators`

### Progression Summary
Added `ProgressDashboardScreen` (`screens/progress_dashboard_screen.dart`) displaying completed and pending activity totals from `shared_preferences`.
Included a custom donut chart (`_DonutChartPainter`), a horizontal bar chart (`_BarRow`), and linear progress indicators for task completion and emergency kit readiness.
Added a **Programs Tracking** bar chart icon button to `DashboardScreen` for quick access.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [4d757eb] - 2026-12-31 12:03:00 IST

- **Progression**: `8780562` --> `18f8424` --> `4d757eb`
- **Old Commit Hash**: `8780562`
- **New Commit Hash**: `4d757eb`
- **Timestamp (IST)**: `2026-12-31 12:03:00 IST`
- **Commit Message**: `feat(search): add global search with category, date, and status filters`

### Progression Summary
Added `SearchScreen` (`screens/search_screen.dart`) to search across volunteers, shifts, and tasks from `shared_preferences`.
Included category filter chips (`All`, `Volunteers`, `Shifts`, `Tasks`), a status dropdown (`All`, `Pending`, `Completed`), and a date picker filter with clear action.
Added a **Search** icon button to `DashboardScreen` for quick access.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [8780562] - 2026-12-31 12:01:10 IST

- **Progression**: `5a13d5d` --> `05f7651` --> `8780562`
- **Old Commit Hash**: `5a13d5d`
- **New Commit Hash**: `8780562`
- **Timestamp (IST)**: `2026-12-31 12:01:10 IST`
- **Commit Message**: `feat(db): integrate SQLite database with CRUD for volunteers, tasks, and shifts`

### Progression Summary
Added `sqflite: ^2.4.1` and `path: ^1.9.1` dependencies to `Source-Code/pubspec.yaml`.
Created singleton `DatabaseService` (`services/database_service.dart`) initializing `shiftaid.db` with `volunteers`, `tasks`, and `shifts` tables.
Implemented complete `insert`, `get`, `update`, and `delete` CRUD operations for all three tables.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [5a13d5d] - 2026-12-31 11:58:30 IST

- **Progression**: `02bf622` --> `8d11bfc` --> `5a13d5d`
- **Old Commit Hash**: `02bf622`
- **New Commit Hash**: `5a13d5d`
- **Timestamp (IST)**: `2026-12-31 11:58:30 IST`
- **Commit Message**: `feat(notifications): add in-app notification history and read status`

### Progression Summary
Added `NotificationsScreen` (`screens/notifications_screen.dart`) showing emergency advisories, upcoming shifts (`shiftaid_shifts`), and pending task deadlines (`shiftaid_tasks`).
Persisted read/unread status in `shared_preferences` (`shiftaid_notifications_read`) with unread badges, tap-to-mark-read, and a **Mark all read** button.
Wired the notification bell icon on `DashboardScreen` to open `NotificationsScreen`.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [02bf622] - 2026-12-31 11:56:20 IST

- **Progression**: `b8fd0e1` --> `dc8afb5` --> `02bf622`
- **Old Commit Hash**: `b8fd0e1`
- **New Commit Hash**: `02bf622`
- **Timestamp (IST)**: `2026-12-31 11:56:20 IST`
- **Commit Message**: `feat(assignments): add volunteer assignment system with role and status tracking`

### Progression Summary
Added `AssignmentsScreen` (`screens/assignments_screen.dart`) to assign volunteers to emergency tasks with responsibilities, availability, and tap-to-cycle status (`Assigned` / `In Progress` / `Completed`).
Persisted assignments offline using `shared_preferences` (`shiftaid_assignments`) with delete support.
Added an **Assignments** action button to the `VolunteersScreen` app bar.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [b8fd0e1] - 2026-12-31 11:53:40 IST

- **Progression**: `6a60392` --> `475ce5a` --> `b8fd0e1`
- **Old Commit Hash**: `6a60392`
- **New Commit Hash**: `b8fd0e1`
- **Timestamp (IST)**: `2026-12-31 11:53:40 IST`
- **Commit Message**: `feat(checklist): add emergency preparedness checklist with progress tracking`

### Progression Summary
Added `ChecklistScreen` (`screens/checklist_screen.dart`) organized into **First Aid**, **Water & Food**, and **Essential Supplies**.
Supports checking/unchecking items persisted in `shared_preferences`, a live readiness progress bar, and a reset button.
Added a **Preparedness Checklist** button to the `GuideScreen` app bar.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [6a60392] - 2026-12-31 11:50:45 IST

- **Progression**: `4cecca2` --> `7a5f79a` --> `6a60392`
- **Old Commit Hash**: `4cecca2`
- **New Commit Hash**: `6a60392`
- **Timestamp (IST)**: `2026-12-31 11:50:45 IST`
- **Commit Message**: `feat(contacts): add Indian emergency contacts page with calling option`

### Progression Summary
Added `EmergencyContactsScreen` (`screens/emergency_contacts_screen.dart`) with verified Indian emergency numbers (`112`, `100`, `101`, `108`, `1078`, `1091`, `1098`, `1906`, `139`).
Included a one-tap calling button on each card that copies the number to the clipboard and shows a dial-ready confirmation dialog.
Linked **Contacts** directly from the Quick Access grid on `DashboardScreen`.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__11-00-00.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [4cecca2] - 2026-12-31 11:09:15 IST

- **Progression**: `6c10f82` --> `f9839ec` --> `4cecca2`
- **Old Commit Hash**: `6c10f82`
- **New Commit Hash**: `4cecca2`
- **Timestamp (IST)**: `2026-12-31 11:09:15 IST`
- **Commit Message**: `feat(safety): add disaster safety guides for floods, earthquakes, cyclones, and fires`

### Progression Summary
Updated `GuideScreen` (`screens/guide_screen.dart`) into a full Disaster Safety Guide index covering **Floods**, **Earthquakes**, **Cyclones**, and **Fires**.
Added `_DisasterDetailScreen` with clear, simple **Before**, **During**, and **After** safety instruction cards for each disaster type.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [6c10f82] - 2026-12-31 11:07:30 IST

- **Progression**: `fb7555f` --> `5490e0f` --> `6c10f82`
- **Old Commit Hash**: `fb7555f`
- **New Commit Hash**: `6c10f82`
- **Timestamp (IST)**: `2026-12-31 11:07:30 IST`
- **Commit Message**: `feat(calendar): add interactive calendar for shifts and task deadlines`

### Progression Summary
Added `CalendarScreen` (`screens/calendar_screen.dart`) using `CalendarDatePicker` to browse dates and view scheduled `EmergencyShift` and `TaskItem` deadlines from `shared_preferences`.
Supports toggling task completion and removing scheduled shifts directly from the selected date view, plus a refresh action.
Updated `DashboardScreen` Quick Access button to open **Calendar** directly.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [fb7555f] - 2026-12-31 11:05:45 IST

- **Progression**: `6c40779` --> `530a0c2` --> `fb7555f`
- **Old Commit Hash**: `6c40779`
- **New Commit Hash**: `fb7555f`
- **Timestamp (IST)**: `2026-12-31 11:05:45 IST`
- **Commit Message**: `feat(tasks): add task management with deadlines, priorities, and status tracking`

### Progression Summary
Added `TaskItem` model (`models/task_item.dart`) storing title, description, deadline, priority, and completion status with JSON serialization.
Created `TasksScreen` (`screens/tasks_screen.dart`) with `All`, `Pending`, and `Done` filter chips, completion checkboxes, add/edit dialogs (`showDatePicker` + priority dropdown), and delete support backed by `shared_preferences`.
Updated `MainShell` (`app.dart`) to show the **Tasks** tab.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [6c40779] - 2026-12-31 11:02:15 IST

- **Progression**: `21a9e08` --> `e20b544` --> `6c40779`
- **Old Commit Hash**: `21a9e08`
- **New Commit Hash**: `6c40779`
- **Timestamp (IST)**: `2026-12-31 11:02:15 IST`
- **Commit Message**: `feat(shifts): add emergency shift planner with add, edit, and delete`

### Progression Summary
Added `EmergencyShift` model (`models/shift.dart`) storing title, date, time, location, and assigned volunteers with JSON serialization.
Replaced `CalculatorScreen` with the **Emergency Shift Planner** supporting add, edit, and delete dialogs using `showDatePicker`, `showTimePicker`, and `shared_preferences` persistence.
Displays volunteer chips, location, date, and time on each shift card.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [21a9e08] - 2026-12-31 11:01:00 IST

- **Progression**: `5d7c4c6` --> `87b68fa` --> `21a9e08`
- **Old Commit Hash**: `5d7c4c6`
- **New Commit Hash**: `21a9e08`
- **Timestamp (IST)**: `2026-12-31 11:01:00 IST`
- **Commit Message**: `feat(volunteers): add profile CRUD with skills and availability`

### Progression Summary
Added `Volunteer` data model (`models/volunteer.dart`) storing name, phone, skills list, and availability with JSON serialization.
Created `VolunteersScreen` (`screens/volunteers_screen.dart`) supporting add, edit, and delete dialogs with `shared_preferences` offline persistence and skill chips.
Added the **Team** tab to `MainShell` (`app.dart`) and updated the Guide index accordingly.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [5d7c4c6] - 2026-12-31 11:00:00 IST

- **Progression**: `1393f11` --> `ccea095` --> `5d7c4c6`
- **Old Commit Hash**: `1393f11`
- **New Commit Hash**: `5d7c4c6`
- **Timestamp (IST)**: `2026-12-31 11:00:00 IST`
- **Commit Message**: `feat(dashboard): display shifts, tasks, emergency updates, and quick access`

### Progression Summary
Upgraded `DashboardScreen` with an Emergency Update banner card, responsive Quick Access buttons (Plan Shift, History, Safety Guide, Check In), Upcoming Shifts cards with status badges, and Priority Tasks cards.
Connected `onOpenHistory` and `onOpenGuide` callbacks in `MainShell` (`app.dart`).
Added snackbar feedback for the Alerts bell button and volunteer Check In action.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

---

## [1393f11] - 2026-12-31 10:58:15 IST

- **Progression**: `aaed0e6` --> `77f4adc` --> `1393f11`
- **Old Commit Hash**: `aaed0e6`
- **New Commit Hash**: `1393f11`
- **Timestamp (IST)**: `2026-12-31 10:58:15 IST`
- **Commit Message**: `feat(auth): add login, registration, validation, and local auth service`

### Progression Summary
Added `AuthService` (`services/auth_service.dart`) using `shared_preferences` with offline-first salted password hashing and session management.
Added `LoginScreen` and `RegisterScreen` with full email, password strength (8+ chars, uppercase, number), and confirm-password validation plus visibility toggles.
Updated `OnboardingScreen` to navigate to `LoginScreen` upon Skip or Get Started.

### Keylogger Report
Latest log file detected: `setup/keylogger/Windows/logs/2026-12-31__10-45-33.log` (not staged or committed).
Keylogger output was not parsed into this entry because Python is unavailable in the sandbox.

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
