//
//  MainTabView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import UIKit

// MARK: - AppTab
enum AppTab: Hashable {
    case trips
    case diary
    case profile
    case setting
}

// MARK: - MainTabView
struct MainTabView: View {
    // รับจาก RootView — ใช้ logout ที่ Settings ไม่สร้าง ViewModel ใหม่
    @Bindable var authViewModel: AuthViewModel
    
    @State private var selectedTab: AppTab = .trips
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            TripsHomeView()
                .tabItem {
                    Label("Trips", systemImage: "suitcase.fill")
                }
                .tag(AppTab.trips)
            
            DiaryTimelineView()
                .tabItem {
                    Label("Diary", systemImage: "book.closed.fill")
                }
                .tag(AppTab.diary)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(AppTab.profile)
            
            SettingsView(authViewModel: authViewModel)
                .tabItem {
                    Label("Setting", systemImage: "gearshape.fill")
                }
                .tag(AppTab.setting)
        }
        // สีแท็บที่เลือก = accent ตาม AppTheme (ห้าม Color.pink เดี่ยว ๆ)
        .onAppear {
            AppTabBarAppearance.apply()
        }
        .tint(AppTheme.Colors.accent)
    }
}

#Preview {
    MainTabView(authViewModel: AuthViewModel())
}
