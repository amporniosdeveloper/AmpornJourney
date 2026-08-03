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
Amporn Journey/
├── LICENSE
├── Amporn Journey.xcodeproj/
├── Amporn JourneyTests/
│   └── DataLayerTests.swift
│
└── Amporn Journey/                          ← app target
    ├── Amporn-Journey-Info.plist
    ├── Assets.xcassets/
    │   ├── AccentColor.colorset/
    │   └── AppIcon.appiconset/
    │
    ├── docs/
    │   ├── README.md
    │   ├── LEARNING_TRACK.md
    │   ├── NAVIGATION.md
    │   ├── PROJECT_BRIEF.md
    │   └── design/                          ← UI reference images
    │
    ├── Models/
    │   ├── Diary/
    │   │   ├── DiaryEntry.swift
    │   │   ├── DiaryFilter.swift
    │   │   ├── DiaryMonthSection.swift
    │   │   └── DiaryViewModel.swift    
    │   ├── Preferences/
    │   │   ├── AppLanguage.swift
    │   │   └── AppThemeID.swift
    │   ├── Profile/
    │   │   └── ProfileMode.swift
    │   ├── Trip/
    │   │   ├── Trip.swift
    │   │   ├── Trip+ListItem.swift
    │   │   ├── NewTripDraft.swift
    │   │   ├── NewTripStep.swift
    │   │   └── EditTripDraft.swift
    │   └── User+Auth/
    │       ├── User.swift
    │       └── AuthIdentity.swift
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
    │   ├── Navigation/
    │   │   ├── RootView.swift
    │   │   └── MainTabView.swift
    │   ├── Auth/
    │   │   ├── LoginView.swift
    │   │   ├── SignUpView.swift
    │   │   ├── ForgotPasswordView.swift
    │   │   └── TermsPrivacyView.swift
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
    │   └── Components/
    │       ├── TermsCheckbox.swift
    │       ├── Button/
    │       │   ├── PrimaryButton.swift
    │       │   └── SocialLoginButton.swift
    │       ├── TextField/
    │       │   ├── AuthTextField.swift
    │       │   ├── FormTextField.swift
    │       │   ├── FormTextEditor.swift
    │       │   └── DividerWithText.swift
    │       ├── Trip/
    │       │   ├── TripCard.swift
    │       │   ├── TripMapPin.swift
    │       │   └── TripThumbnailView.swift
    │       ├── Profile/
    │       │   ├── ProfileCardView.swift
    │       │   ├── ProfileAvatarView.swift
    │       │   ├── ProfileInfoRow.swift
    │       │   └── EditProfileForm.swift
    │       └── Setting/
    │           ├── SettingsRow.swift
    │           └── SettingsSectionCard.swift
    │
    ├── Service/
    │   ├── Auth/
    │   │   └── FirebaseAuthService.swift
    │   ├── Error/
    │   │   └── TripUpdateError.swift
    │   └── Repository/
    │       ├── UserRepository.swift
    │       ├── TripRepository.swift
    │       └── ThemeStore.swift
    │
    └── Resources/
        ├── Amporn_JourneyApp.swift          ← @main
        ├── GoogleService-Info.plist
        ├── Formatting/
        │   └── AppDateFormat.swift
        ├── Localization/                   
        │   ├── AppString.swift             
        │   ├── AppStrings+Settings.swift
        │   ├── AppStrings+Auth.swift
        │   ├── AppStrings+TabsTrips.swift
        │   ├── AppStrings+Empty.swift
        │   └── AppStrings+Errors.swift
        ├── Theme/
        │   ├── AppTheme.swift
        │   ├── AppTabBarAppearance.swift
        │   ├── ThemeCatalog.swift
        │   ├── ThemePalette.swift
        │   ├── ThemePaletteSwatches.swift
        │   ├── ThemeOptionCard.swift
        │   └── ThemePickerView.swift
        └── Utilities/
            └── TransferableImageData.swift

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
