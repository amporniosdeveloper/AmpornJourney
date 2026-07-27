# 🌏 AmpornJourney

A modern **offline-first iOS travel journal** built with **SwiftUI, MVVM, SwiftData, and MapKit**.

Designed as a production-grade portfolio project demonstrating scalable architecture, reactive UI, and Apple's latest frameworks.

![Platform](https://img.shields.io/badge/platform-iOS%2017%2B-lightgrey)
![Swift](https://img.shields.io/badge/Swift-6-orange)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-blue)
![Storage](https://img.shields.io/badge/Storage-SwiftData-green)

---

# 📱 Screenshots

| Home | Trip Detail | Map |
|------|-------------|-----|
| *(Coming Soon)* | *(Coming Soon)* | *(Coming Soon)* |

---

# ✨ Features

- 🔐 Local Authentication
- 🌏 Travel Timeline
- 📓 Diary Journal
- 📍 Interactive MapKit
- ❤️ Favorite Trips
- 📷 Photo Gallery
- ⭐ Smart Filtering
- 📝 Full CRUD Operations
- 🚀 Offline-first Data Persistence

---

# 🛠 Tech Stack

- SwiftUI
- SwiftData
- MVVM
- Observation
- Async/Await
- MapKit
- Git
- Xcode 26

---
# 🏗 Architecture

AmpornJourney follows the **MVVM (Model–View–ViewModel)** architecture to separate UI, business logic, and data management, making the project easier to maintain and scale.

                User Interaction
                       │
                       ▼
                  ┌─────────┐
                  │  View   │
                  │ SwiftUI │
                  └────┬────┘
                       │
                 User Actions
                       │
                       ▼
              ┌─────────────────┐
              │    ViewModel    │
              │ Business Logic  │
              │ Validation      │
              │ State Handling  │
              └────┬────────────┘
                   │
          Read / Write Data
                   │
                   ▼
             ┌──────────────┐
             │  SwiftData   │
             │ Persistence  │
             └────┬─────────┘
                  │
                  ▼
             ┌──────────────┐
             │    Model     │
             │ Trip / User  │
             │ DiaryEntry   │
             └──────────────┘
```

# 📁 Project Structure

AmpornJourney/
├── .swiftlint.yml
├── LICENSE
├── Amporn Journey.xcodeproj/
├── Amporn JourneyTests/
│   └── DataLayerTests.swift
│
└── Amporn Journey/
    ├── Assets.xcassets/
    │
    ├── Models/
    │   ├── User.swift
    │   ├── Trip.swift
    │   ├── Trip+ListItem.swift
    │   ├── DiaryEntry.swift
    │   ├── DiaryFilter.swift
    │   ├── DiaryMonthSection.swift
    │   ├── DiaryViewModel..swift
    │   ├── EditTripDraft.swift
    │   ├── NewTripDraft.swift
    │   ├── NewTripStep.swift
    │   └── Preferences/
    │       ├── AppLanguage.swift
    │       └── AppThemeID.swift
    │
    ├── ViewModels/
    │   ├── AuthViewModel.swift
    │   ├── TripsViewModel.swift
    │   ├── NewTripWizardViewModel.swift
    │   ├── EditTripViewModel.swift
    │   ├── ProfileViewModel.swift
    │   └── SettingsViewModel.swift
    │
    ├── Views/
    │   ├── Auth/
    │   │   ├── LoginView.swift
    │   │   ├── SignUpView.swift
    │   │   └── ForgotPasswordView.swift
    │   ├── Components/
    │   │   ├── TermsCheckbox.swift
    │   │   ├── Button/
    │   │   │   ├── PrimaryButton.swift
    │   │   │   └── SocialLoginButton.swift
    │   │   ├── TextField/
    │   │   │   ├── AuthTextField.swift
    │   │   │   ├── FormTextField.swift
    │   │   │   ├── FormTextEditor.swift
    │   │   │   └── DividerWithText.swift
    │   │   ├── Trip/
    │   │   │   ├── TripCard.swift
    │   │   │   ├── TripMapPin.swift
    │   │   │   └── TripThumbnailView.swift
    │   │   ├── Profile/
    │   │   │   ├── ProfileAvatarView.swift
    │   │   │   ├── ProfileCardView.swift
    │   │   │   ├── ProfileInfoRow.swift
    │   │   │   └── EditProfileForm.swift
    │   │   └── Setting/
    │   │       ├── SettingsRow.swift
    │   │       └── SettingsSectionCard.swift
    │   ├── Trips/
    │   │   ├── TripHomeView.swift
    │   │   ├── TripsListView.swift
    │   │   ├── TripsMapView.swift
    │   │   ├── TripDetailView.swift
    │   │   ├── NewTripFlow/
    │   │   │   ├── NewTripWizardView.swift
    │   │   │   ├── NewTripPhotosStepView.swift
    │   │   │   ├── NewTripInfoStepView.swift
    │   │   │   ├── NewTripLocationStepView.swift
    │   │   │   └── NewTripReviewStepView.swift
    │   │   └── EditTrip/
    │   │       ├── EditTripView.swift
    │   │       ├── EditTripForm.swift
    │   │       └── EditTripPhotosStrip.swift
    │   ├── Diary/
    │   │   ├── DiaryTimelineView.swift
    │   │   └── DiaryTimelineRow.swift
    │   ├── Profile/
    │   │   ├── ProfileView.swift
    │   │   └── EditProfileView.swift
    │   ├── Settings/
    │   │   └── SettingsView.swift
    │   └── Navigation/
    │       ├── RootView.swift
    │       └── MainTabView.swift
    │
    ├── Repository/
    │   ├── TripRepository.swift
    │   ├── UserRepository.swift
    │   ├── ThemeStore.swift
    │   └── Error/
    │       └── TripUpdateError.swift
    │
    ├── Resources/
    │   ├── Amporn_JourneyApp.swift
    │   ├── Formatting/
    │   │   └── AppDateFormat.swift
    │   ├── Utilities/
    │   │   └── TransferableImageData.swift
    │   └── Theme/
    │       ├── AppTheme.swift
    │       ├── AppTabBarAppearance.swift
    │       ├── ThemeCatalog.swift
    │       ├── ThemeOptionCard.swift
    │       ├── ThemePalette.swift
    │       ├── ThemePaletteSwatches.swift
    │       └── ThemePickerView.swift
    │
    └── docs/
        ├── README.md
        ├── PROJECT_BRIEF.md
        ├── LEARNING_TRACK.md
        ├── NAVIGATION.md
        └── design/
            ├── 00-full-board.png
            ├── 01-auth-login.png
            ├── 02-auth-signup.png
            ├── 03-trips-list.png
            ├── 04-trip-map.png
            ├── 05-new-trip-wizard.png
            ├── 06-trip-detail.png
            ├── 07-edit-trip.png
            ├── 08-diary.png
            ├── 09-profile.png
            ├── 10-edit-profile.png
            └── 11-setting.png

# 💡 Why this project?

AmpornJourney was built as a portfolio application to demonstrate modern iOS development practices using Apple's latest technologies.

The project emphasizes:

- Clean Architecture
- Reactive UI
- Offline-first Design
- Maintainable Codebase
- Production-ready Structure

---

# 🚀 Future Roadmap

- CloudKit Sync
- Widget Support
- Apple Watch
- SharePlay
- Unit Testing
- UI Testing
- CI/CD Pipeline

---

# ⚙️ Getting Started

```bash
git clone https://github.com/amporniosdeveloper/AmpornJourney.git
```

Open

```
Amporn Journey.xcodeproj
```

Run with

```
Xcode 26
iOS 17+
```

---

# 👩‍💻 Author

**Amporn Sonthi**

🌸 A Little iOS Developer

GitHub:
https://github.com/amporniosdeveloper

Mail: 
amporn.ios.developer@gmail.com
