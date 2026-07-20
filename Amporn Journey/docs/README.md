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
├── README.md
├── TASKS.md
├── PROJECT_BRIEF.md

├── Models/
│   ├── User.swift
│   ├── Trip.swift
│   └── DiaryEntry.swift
├── ViewModels/
│   ├── AuthViewModel.swift
│   ├── TripsViewModel.swift
│   ├── DiaryViewModel.swift
│   └── ProfileViewModel.swift
├── Views/
│   ├── Auth/
│   │   ├── LoginView.swift
│   │   └── SignUpView.swift
│   │   └── ForgotPasswordView.swift
│   ├── Components/
│   │   ├── AuthTextField.swift
│   │   ├── PrimaryButton.swift
│   │   ├── SocialLoginButton.swift
│   │   └── DividerWithText.swift
│   ├── Trips/
│   │   ├── TripsListView.swift
│   │   ├── TripsMapView.swift
│   │   ├── NewTripFlow/
│   │   └── TripDetailView.swift
│   ├── Diary/
│   │   └── DiaryTimelineView.swift
│   ├── Profile/
│   │   └── ProfileView.swift
│   └── Settings/
│       └── SettingsView.swift
├── Navigation/
│   ├── RootView.swift
│   └── MainTabView.swift
├── Resources/
        ├── Theme/
                      └── AppTheme.swift
        ├──Amporn_JourneyApp.swift
---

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

LinkIn: 

Mail: 
amporn.ios.developer@gmail.com
