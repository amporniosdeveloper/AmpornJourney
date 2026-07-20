# 🗺️ Project Brief — AmpornJourney

## 1. Product Vision & Problem Statement
Modern travelers frequently capture memories across disjointed platforms (notes apps, photo galleries, map pins). This creates fragmented travel logs that lack cohesive chronological and geographical contexts.

**AmpornJourney** solves this by establishing an offline-first, architectural blueprint for a localized travel journal. It seamlessly unifies photo captures, geographic coordinates, and structural diary entries into a single reactive dashboard.

## 2. Target Audience & Core Scope
- **Target Audience:** Independent travelers, digital nomads, and memory hobbyists who prioritize privacy and standalone, offline data persistence.
- **Minimum Viable Product (MVP) Scope:**
  - Secure Local Profile & Session Setup.
  - Interactive Trip Canvas (Toggle between Map and List Viewports).
  - A 4-Step Wizard Creation Flow ensuring transaction safety.
  - Chronological Diary Timeline bound explicitly to Trip Entities.

## 3. Technical Reasoning & Architectural Safeguards
To present a production-grade codebase suitable for enterprise review, the following native iOS frameworks and design patterns were deliberately selected:

### Architectural Framework: Decoupled MVVM
- **Decision: Separate the Presentation boundaries entirely from the underlying Persistence layers.
- **Trade-off:** Increases layout mapping setups but isolates the ViewModels entirely, enabling standalone unit testing and mocking configurations independent of the UI rendering engine.

### Persistence Engine: SwiftData (iOS 17+)
- **Decision:** Adopt Apple’s modern Swift-native persistence layer instead of legacy UIKit CoreData wrappers.
- ** safeguard:** Automated graph linkages via Inverse Object Relationships. Cascading delete rules (`.cascade`) are tightly enforced to eliminate data fragmentation or orphaned files inside local device boundaries.

### Performance Layer: Offloaded Binary Payloads
- **Decision:** Enforce `@Attribute(.externalStorage)` on all rich-media properties.
- **Trade-off:** Instructs SwiftData to separate heavy image binary files straight into local disk directories, leaving high-performance lightweight pointers in the main database table to guarantee flawless UI scrolling frames.
