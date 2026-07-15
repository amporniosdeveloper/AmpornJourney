# 📋 Project Backlog & Task Matrix — AmpornJourney

This document tracks the incremental development progress of AmpornJourney following strict Agile/Scrum vertical execution slices.

## 🟦 Epic 1: Database Architecture & Infrastructure (Current Sprint)
- [X] **Task 1.1:** Build Core Relational SwiftData Models (`User`, `Trip`, `DiaryEntry`) with explicit cascade rules.
- [X] **Task 1.2:** Configure global shared `ModelContainer` context hooks inside the App Entry file.
- [X] **Task 1.3:** Setup Unit Testing suite with an isolated in-memory storage configurations (`isStoredInMemoryOnly: true`).
Github:

## ⬜ Epic 2: Entry Gate & Session Management
- [ ] **Task 2.1:** Implement `AuthViewModel` to handle mock registration validation states.
- [ ] **Task 2.2:** Build SwiftUI layouts for `LoginView` and `SignUpView` with reactive text validation.
- [ ] **Task 2.3:** Establish `RootView` navigation router to bridge user states cleanly.
 Github:

## ⬜ Epic 3: Core Travel Engine (Trips Matrix)
- [ ] **Task 3.1:** Compose `MainTabView` core navigation wrapper shell.
- [ ] **Task 3.2:** Build declarative `TripsListView` layout displaying dynamic summary counts.
- [ ] **Task 3.3:** Integrate `TripsMapView` using native MapKit framework and coordinates binding loops.
 Github:

## ⬜ Epic 4: The 4-Step Guided Creation Flow (Wizard)
- [ ] **Task 4.1:** Establish a state machine to safely hold transient data inputs without prematurely hitting the database context.
- [ ] **Task 4.2:** Design UI Steps 1 to 4 (Media Asset Selection -> Contextual Details -> Spatial Geolocation Map -> Review and Commit Layouts).
   Github:

## ⬜ Epic 5: Deep-Dive Diary Timeline & Adjustments
- [ ] **Task 5.1:** Render `DiaryTimelineView` displaying unified, sorted travel aggregates.
- [ ] **Task 5.2:** Build `ProfileView` and localized dynamic `SettingsView` (Theme/Language selectors).
- [ ] **Task 5.3:** Refactor global error handlers using structured enum mappings.
  Github:
