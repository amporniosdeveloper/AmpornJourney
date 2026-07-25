import SwiftUI
import UIKit

enum AppTab: Hashable {
    case trips, diary, profile, setting
}

struct MainTabView: View {
    @Bindable var authViewModel: AuthViewModel

    // สำคัญ: อ่าน ThemeStore ใน View → เปลี่ยนธีมแล้ว body รีรัน
    @State private var themeStore = ThemeStore.shared
    @State private var selectedTab: AppTab = .trips

    var body: some View {
        TabView(selection: $selectedTab) {
            TripsHomeView()
                .tabItem { Label("Trips", systemImage: "suitcase.fill") }
                .tag(AppTab.trips)

            DiaryTimelineView()
                .tabItem { Label("Diary", systemImage: "book.closed.fill") }
                .tag(AppTab.diary)

            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.fill") }
                .tag(AppTab.profile)

            SettingsView(authViewModel: authViewModel)
                .tabItem { Label("Setting", systemImage: "gearshape.fill") }
                .tag(AppTab.setting)
        }
        // บังคับสร้าง TabView ใหม่เมื่อธีมเปลี่ยน (appearance ถึงติด)
        .id(themeStore.selectedThemeID)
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
