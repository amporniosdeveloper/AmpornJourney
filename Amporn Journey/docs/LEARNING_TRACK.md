Learning Track — Amporn Journey

บอร์ดรวม --> docs/design/00-full-board.png
ลิงก์หน้า / tab --> docs/NAVIGATION.md
จอแยกรายหน้า --> docs/design/01-… ถึง 11-…

Epics (mirror Trello)

[Epic 1]: Database Architecture & Infrastructure

Goal: Create core SwiftData models with relationships for the application data layer.

Acceptance Criteria:
- Implement User, Trip, and DiaryEntry as SwiftData @Model
- One-to-Many: User → Trips, Trip → DiaryEntries
-  Shared ModelContainer in app entry
- Unit tests use in-memory configuration

Checklist - Trello:
[X] Task 1.1: Build Core Relational SwiftData Models (User, Trip, DiaryEntry) with explicit cascade rules
[X] Task 1.2: Configure global shared ModelContainer in App Entry
[X] Task 1.3: Unit testing suite with isStoredInMemoryOnly: true

******************************************************************************

[Epic 2]: Entry Gate & Session Management

Goal: Mock local auth UI + session routing so unauthenticated users cannot reach the main app.

Acceptance Criteria:
- Single AuthViewModel owned by RootView (no duplicate instances)
- Login + SignUp match design (AppTheme + shared components)
- Forgot Password as sheet/modal
- Auth success leaves auth stack; logout returns to Login
- SignUp validates fields + Terms gate

Checklist - Trello:
[X] Task 2.1: AuthViewModel — mock validation + session (login, signUp, logout, social mocks)
[X] Task 2.2: Create UI from design docs/design/01-auth-login.png and  02-auth-signup.png
[X] Task 2.3: RootView bridges isAuthenticated → main vs auth

******************************************************************************

[Epic 3]: Core Travel Engine (Trips Matrix)

Goal: After login, user lands on main shell with 4 tabs. Trips supports List/Map entry points; create-trip flow is Epic 4.

Acceptance Criteria:
- Bottom tabs: Trips, Diary, Profile, Setting (icons per UI)
- Default tab after auth = Trips (List)
- Trips can host List ↔ Map toggle without leaving the tab
- FAB + on Trips; real wizard in Epic 4
- Trip list cards (image, title, country, date, favorite) in 3.2

Checklist - Trello: 
[X] Task 3.1: MainTabView shell + wire RootView → MainTab (placeholder per tab; default Trips; stub ListMap + FAB)
[X] Task 3.2: Create UI from design: docs/design/03-trips-list.png, 04-trip-map.png and 06-trip-detail.png
[X] Task 3.3: TripsMapView — Add MapKit + pin binding from trip coordinates
[X] Task 3.4: TripDetailView —Update header, metadata, notes/memories, gallery, Edit/Delete entry points (actions may stub)

******************************************************************************

[Epic 4]: The 4-Step Guided Creation Flow (Wizard)

Goal: Create a Trip in 4 steps with a draft state machine that does not write SwiftData until final confirm.

Acceptance Criteria:
- Entry from Trips FAB +
- Steps: (1) Photos (2) Info (3) Location (4) Review/Save
- Draft in memory / ViewModel — no premature modelContext.insert
- Cancel discards draft; Save commits Trip
- After save → dismiss → Trips updates

Checklist - Trello:
[X] Task 4.1: Wizard state machine / draft model (step index, per-step validation, cancel/save)
[X] Task 4.2: Update fix issues ui from design: docs/design/03-trips-list.png, 04-trip-map.png and 06-trip-detail.png
[X] Task 4.3: Step 3 UI — Update mapkit pick location + place name + save SwiftData

******************************************************************************

[Epic 5]: Diary, Profile & Settings

Goal: Finish remaining tabs — diary timeline, profile edit, settings with theme selection.

Acceptance Criteria:
- Diary timeline grouped by month/year; All vs Favorites filter
- Profile + Edit Profile (avatar, name, bio, email, member since, DOB)
- Settings: Language + Theme (Vintage / Pastel / Travel Diary) via centralized theme
- Tab bar stays consistent

Checklist - Trello: 
[X] Task 5.1: Render `DiaryTimelineView` displaying unified, sorted travel aggregates.
[X] Task 5.2: Create UI from design docs/design/08-diary.png, 09-profile.png, 10-edit-profile.png and 11-setting.png
[X] Task 5.3: Add theme selection wired to theme store / AppTheme

******************************************************************************
[Epic 6]: EditTrip draft VM, photos/fields, save via TripRepository, wire จาก Detail 

Goal:
Enable users to edit an existing trip from Trip Detail by loading data into an EditTripDraft ViewModel, updating photos and form fields, and persisting changes through TripRepository.

[X] Task 6.1: Create UI from design: docs/design/07-edit-trip.png 
[X] Task 6.2: Wire Detail → EditTrip -> bind form/photos
[X] Task 6.3: TripRepository.update + save + reload

******************************************************************************

[Epic 7]: SwiftLint, Code Format & Cursor IDE Workflow

Goal:
Establish a consistent code quality standard with SwiftLint + Cursor IDE so the team writes and reviews code the same way, and reduce style warnings before merge.

Acceptance Criteria:
Install and configure .swiftlint.yml in the project
Install SwiftLint CLI + Cursor extension (vknabel.vscode-swiftlint)
Run swiftlint and fix major violations down to an acceptable level
Define key rules in use, such as identifier_name, implicit_optional_initialization, trailing_comma, line_length
Write a short usage note (Problems panel / lint in Cursor) for yourself or the team

[X] Task 7.1: Install SwiftLint (Homebrew) and configure + add .swiftlint.yml in the project.
[X] Task 7.2: Install SwiftLint CLI + Cursor extension (vknabel.vscode-swiftlint)
[X] Task 7.3: Run swiftlint and fix major violations down to an acceptable level
[X] Task 7.4: Define key rules in use, such as identifier_name, implicit_optional_initialization, trailing_comma, line_length
