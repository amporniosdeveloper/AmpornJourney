import SwiftUI
import UIKit

enum AppTab: Hashable {
    case trips, diary, profile, setting
}

struct MainTabView: View {
    @Bindable var authViewModel: AuthViewModel
    @State private var themeStore = ThemeStore.shared
    @State private var selectedTab: AppTab = .trips

    var body: some View {
        TabView(selection: $selectedTab) {
            TripsHomeView(authViewModel: authViewModel)
                .tabItem { Label(themeStore.text(.tabTrips), systemImage: "suitcase.fill") }
                .tag(AppTab.trips)

            DiaryTimelineView(authViewModel: authViewModel)
                .tabItem { Label(themeStore.text(.tabDiary), systemImage: "book.closed.fill") }
                .tag(AppTab.diary)

            ProfileView(authViewModel: authViewModel)
                .tabItem { Label(themeStore.text(.tabProfile), systemImage: "person.fill") }
                .tag(AppTab.profile)

            SettingsView(authViewModel: authViewModel)
                .tabItem { Label(themeStore.text(.tabSettings), systemImage: "gearshape.fill") }
                .tag(AppTab.setting)
        }
        .id("\(themeStore.selectedThemeID.rawValue)-\(themeStore.selectedLanguage.rawValue)")
        .tint(themeStore.palette.accent)
        .onAppear {
            AppTabBarAppearance.apply(
                accent: themeStore.palette.accent,
                inactive: themeStore.palette.tabInactive
            )
        }
        .onChange(of: themeStore.selectedThemeID) { _, _ in
            AppTabBarAppearance.apply(
                accent: themeStore.palette.accent,
                inactive: themeStore.palette.tabInactive
            )
        }
    }
}
