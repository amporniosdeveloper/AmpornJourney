# Learning Track — Amporn Journey

> **Source of truth สำหรับ progress** (แบบ A)  
> ใช้ไฟล์นี้แทน `TASKS.md` — ไม่มีไฟล์ backlog ซ้ำใน repo  
> Mirror ลง Trello ได้ทีละ Epic (Goal + Acceptance Criteria + Checklist)

---

## Quick status (อ่านตรงนี้ก่อน)

| รายการ | ค่า |
|--------|-----|
| **Current Epic** | Epic 3 — Core Travel Engine |
| **Current Task** | **3.1 MainTabView shell** |
| **Epic 1** | Done |
| **Epic 2** | Done (verify บน Simulator ก่อนเริ่ม 3.1) |
| **ถัดไปหลัง 3.1** | Task 3.2 TripsListView |

### Task 3.1 scope (ตกลงแล้ว)

**ทำ**
- `RootView` หลัง login → `MainTabView`
- Tab bar 4 แท็บ: Trips / Diary / Profile / Setting
- เนื้อแท็บเป็น **placeholder** ได้
- แท็บ Trips มี **ที่ว่าง** สำหรับ List\|Map + FAB `+`

**ยังไม่ทำจริง** (= ยังไม่ทำฟีเจอร์เต็มตาม design)
- การ์ดทริป / search / favorite → 3.2
- MapKit pins → 3.3
- Trip Detail → 3.4
- New Trip wizard → Epic 4
- Diary / Profile / Theme จริง → Epic 5

---

## Teaching rules

1. อ่าน `docs/README.md`, `docs/PROJECT_BRIEF.md`, `docs/LEARNING_TRACK.md`, `docs/NAVIGATION.md` ก่อนสอน
2. อ้าง UI จาก `docs/design/`
3. สอนทีละ Task — ไม่กระโดด Epic
4. ก่อนลงโค้ด: สรุปแนวสอน → รอ confirm → ค่อยสอน
5. โหมดปกติ: สอนในแชทอย่างเดียว ห้ามแก้ไฟล์ เว้นแต่ขอชัดเจน
6. โครงบท: Context UI → Architecture why → Code → อธิบาย → Interview points → Checklist
7. Reuse `AppTheme` / shared components — ห้าม magic colors
8. คำนึงทีมหลายคน: naming, ownership, PR เล็กตาม Task

---

## Design refs

| ใช้เมื่อ | Path |
|---------|------|
| บอร์ดรวม | `docs/design/00-full-board.png` |
| ลิงก์หน้า / tab | `docs/NAVIGATION.md` |
| จอแยกรายหน้า | `docs/design/01-…` ถึง `11-…` |

---

# Epics (mirror Trello)

## [Epic 1]: Database Architecture & Infrastructure

**Status:** Done

**Goal:** Create core SwiftData models with relationships for the application data layer.

**Acceptance Criteria**
- Implement `User`, `Trip`, and `DiaryEntry` as SwiftData `@Model`
- One-to-Many: User → Trips, Trip → DiaryEntries
- Shared `ModelContainer` in app entry
- Unit tests use in-memory configuration

**Checklist**
- [x] **Task 1.1:** Build Core Relational SwiftData Models (`User`, `Trip`, `DiaryEntry`) with explicit cascade rules
- [x] **Task 1.2:** Configure global shared `ModelContainer` in App Entry
- [x] **Task 1.3:** Unit testing suite with `isStoredInMemoryOnly: true`

---

## [Epic 2]: Entry Gate & Session Management

**Status:** Done

**Goal:** Mock local auth UI + session routing so unauthenticated users cannot reach the main app.

**Acceptance Criteria**
- Single `AuthViewModel` owned by `RootView` (no duplicate instances)
- Login + SignUp match design (`AppTheme` + shared components)
- Forgot Password as sheet/modal
- Auth success leaves auth stack; logout returns to Login
- SignUp validates fields + Terms gate

**Checklist**
- [x] **Task 2.1:** `AuthViewModel` — mock validation + session (`login`, `signUp`, `logout`, social mocks)
- [x] **Task 2.2:** `LoginView` + `SignUpView` + Forgot Password + Terms (UI per design)
- [x] **Task 2.3:** `RootView` bridges `isAuthenticated` → main vs auth

---

## [Epic 3]: Core Travel Engine (Trips Matrix)

**Status:** In Progress — 0/4

**Goal:** After login, user lands on main shell with 4 tabs. Trips supports List/Map entry points; create-trip flow is Epic 4.

**Acceptance Criteria**
- Bottom tabs: Trips, Diary, Profile, Setting (icons per UI)
- Default tab after auth = Trips (List)
- Trips can host List ↔ Map toggle without leaving the tab
- FAB `+` on Trips; real wizard in Epic 4
- Trip list cards (image, title, country, date, favorite) in 3.2
- Map pins in 3.3
- Trip Detail in 3.4

**Checklist (copy ลง Trello ได้)**
- [ ] **Task 3.1:** `MainTabView` shell + wire `RootView` → MainTab (placeholder per tab; default Trips; stub List\|Map + FAB)
- [ ] **Task 3.2:** `TripsListView` — search area, List\|Map segment host, trip cards, favorite affordance (mock data OK first)
- [ ] **Task 3.3:** `TripsMapView` — MapKit + pin binding from trip coordinates
- [ ] **Task 3.4:** `TripDetailView` — header, metadata, notes/memories, gallery, Edit/Delete entry points (actions may stub)

---

## [Epic 4]: The 4-Step Guided Creation Flow (Wizard)

**Status:** Backlog — 0/5

**Goal:** Create a Trip in 4 steps with a draft state machine that does **not** write SwiftData until final confirm.

**Acceptance Criteria**
- Entry from Trips FAB `+`
- Steps: (1) Photos (2) Info (3) Location (4) Review/Save
- Draft in memory / ViewModel — no premature `modelContext.insert`
- Cancel discards draft; Save commits Trip
- After save → dismiss → Trips updates

**Checklist (copy ลง Trello ได้)**
- [ ] **Task 4.1:** Wizard state machine / draft model (step index, per-step validation, cancel/save)
- [ ] **Task 4.2:** Step 1 UI — photo selection grid
- [ ] **Task 4.3:** Step 2 UI — title, country, date, notes, memories
- [ ] **Task 4.4:** Step 3 UI — MapKit pick location + place name
- [ ] **Task 4.5:** Step 4 UI — review + commit to SwiftData

---

## [Epic 5]: Diary, Profile & Settings

**Status:** Backlog — 0/4

**Goal:** Finish remaining tabs — diary timeline, profile edit, settings with theme selection.

**Acceptance Criteria**
- Diary timeline grouped by month/year; All vs Favorites filter
- Profile + Edit Profile (avatar, name, bio, email, member since, DOB)
- Settings: Language + Theme (Vintage / Pastel / Travel Diary) via centralized theme
- Tab bar stays consistent

**Checklist (copy ลง Trello ได้)**
- [ ] **Task 5.1:** `DiaryTimelineView` — grouped timeline + favorite filter
- [ ] **Task 5.2:** `ProfileView` + `EditProfileView`
- [ ] **Task 5.3:** `SettingsView` + Theme selection wired to theme store / `AppTheme`
- [ ] **Task 5.4:** Structured error mapping enum (polish)

---

## Definition of Done (ทุก Task)

- [ ] UI อ้าง `docs/design/` ได้
- [ ] MVVM ชัด — View ไม่ถือ business validation หลัก
- [ ] ไม่มี duplicate source-of-truth state
- [ ] Build ผ่านบน Simulator
- [ ] ติ๊ก checklist ในไฟล์นี้ + Trello

## PR boundaries (ทีมหลายคน)

- 1 Task ≈ 1 branch ≈ 1 PR เมื่อเป็นไปได้
- ห้ามผสม Wizard เข้า PR ของ MainTab shell
- ตัวอย่างชื่อ: `feat(tab)/main-tab-shell`, `feat(trips)/list-cards`
