Learning Track — Amporn Journey

Teaching rules
1. อ่าน docs/README.md, docs/PROJECT_BRIEF.md, docs/LEARNING_TRACK.md, docs/NAVIGATION.md ก่อนสอน
2. อ้าง UI จาก docs/design/
3. สอนทีละ Task — ไม่กระโดด Epic
4. ก่อนลงโค้ด: สรุปแนวสอน → รอ confirm → ค่อยสอน
5.โหมดปกติ: สอนในแชทอย่างเดียว ห้ามแก้ไฟล์ เว้นแต่ขอชัดเจน
6.โครงบท: Context UI → Architecture why → Code → อธิบาย → Interview points → Checklist
7.Reuse AppTheme / shared components — ห้าม magic colors
8. คำนึงทีมหลายคน: naming, ownership, PR เล็กตาม Task

* Design refs * 

บอร์ดรวม --> docs/design/00-full-board.png
ลิงก์หน้า / tab --> docs/NAVIGATION.md
จอแยกรายหน้า --> docs/design/01-… ถึง 11-…

Epics (mirror Trello)

[Epic 1]: Database Architecture & Infrastructure
Goal: Create core SwiftData models with relationships for the application data layer.

Acceptance Criteria
- Implement User, Trip, and DiaryEntry as SwiftData @Model
- One-to-Many: User → Trips, Trip → DiaryEntries
-  Shared ModelContainer in app entry
- Unit tests use in-memory configuration

Checklist - Trello 
[X] Task 1.1: Build Core Relational SwiftData Models (User, Trip, DiaryEntry) with explicit cascade rules
[X] Task 1.2: Configure global shared ModelContainer in App Entry
[X] Task 1.3: Unit testing suite with isStoredInMemoryOnly: true

******************************************************************************

[Epic 2]: Entry Gate & Session Management
Goal: Mock local auth UI + session routing so unauthenticated users cannot reach the main app.

Acceptance Criteria
- Single AuthViewModel owned by RootView (no duplicate instances)
- Login + SignUp match design (AppTheme + shared components)
- Forgot Password as sheet/modal
- Auth success leaves auth stack; logout returns to Login
- SignUp validates fields + Terms gate

Checklist - Trello 
[X] Task 2.1: AuthViewModel — mock validation + session (login, signUp, logout, social mocks)
[X] Task 2.2: LoginView + SignUpView + Forgot Password + Terms (UI per design)
[X] Task 2.3: RootView bridges isAuthenticated → main vs auth

******************************************************************************

[Epic 3]: Core Travel Engine (Trips Matrix)
Goal: After login, user lands on main shell with 4 tabs. Trips supports List/Map entry points; create-trip flow is Epic 4.

Acceptance Criteria
- Bottom tabs: Trips, Diary, Profile, Setting (icons per UI)
- Default tab after auth = Trips (List)
- Trips can host List ↔ Map toggle without leaving the tab
- FAB + on Trips; real wizard in Epic 4
- Trip list cards (image, title, country, date, favorite) in 3.2

Checklist - Trello 
[X] Task 3.1: MainTabView shell + wire RootView → MainTab (placeholder per tab; default Trips; stub ListMap + FAB)
[X] Task 3.2: TripsListView — search area, ListMap segment host, trip cards, favorite affordance (mock data OK first)
[X] Task 3.3: TripsMapView — MapKit + pin binding from trip coordinates
[X] Task 3.4: TripDetailView — header, metadata, notes/memories, gallery, Edit/Delete entry points (actions may stub)

******************************************************************************

[Epic 4]: The 4-Step Guided Creation Flow (Wizard)
Goal: Create a Trip in 4 steps with a draft state machine that does not write SwiftData until final confirm.

Acceptance Criteria
- Entry from Trips FAB +
- Steps: (1) Photos (2) Info (3) Location (4) Review/Save
- Draft in memory / ViewModel — no premature modelContext.insert
- Cancel discards draft; Save commits Trip
- After save → dismiss → Trips updates

Checklist - Trello
[X] Task 4.1: Wizard state machine / draft model (step index, per-step validation, cancel/save)
[X] Task 4.2: Step 1 UI — photo selection grid
[X] Task 4.3: Step 2 UI — title, country, date, notes, memories
[X] Task 4.4: Step 3 UI — MapKit pick location + place name
[X] Task 4.5: Step 4 UI — review + commit to SwiftData

******************************************************************************

[Epic 5]: Diary, Profile & Settings
Goal: Finish remaining tabs — diary timeline, profile edit, settings with theme selection.

Acceptance Criteria
- Diary timeline grouped by month/year; All vs Favorites filter
- Profile + Edit Profile (avatar, name, bio, email, member since, DOB)
- Settings: Language + Theme (Vintage / Pastel / Travel Diary) via centralized theme
- Tab bar stays consistent

Checklist - Trello 
[X] Task 5.1: DiaryTimelineView — grouped timeline + favorite filter
[X] Task 5.2: ProfileView + EditProfileView
[X] Task 5.3: SettingsView + Theme selection wired to theme store / AppTheme

******************************************************************************
[Epic 6]: EditTrip draft VM, photos/fields, save via TripRepository, wire จาก Detail 

[X] Task 6.1: Create UI from design: docs/design/07-edit-trip.png 
[X] Task 6.2: Wire Detail → EditTrip -> bind form/photos
[X] Task 6.3: TripRepository.update + save + reload
