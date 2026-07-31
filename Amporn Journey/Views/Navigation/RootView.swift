//
//  RootView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var authViewModel = AuthViewModel()
    @State private var themeStore = ThemeStore.shared
    @State private var completeProfileViewModel = ProfileViewModel()

    var body: some View {
        Group {
            if !authViewModel.isAuthenticated {
                LoginView(authViewModel: authViewModel)
            } else if authViewModel.needsProfileCompletion {
                NavigationStack {
                    EditProfileView(
                        mode: .complete,
                        sessionUserID: authViewModel.currentUserID,
                        authViewModel: authViewModel,
                        viewModel: completeProfileViewModel
                    )
                }
                .onAppear {
                    completeProfileViewModel.load(
                        sessionUserID: authViewModel.currentUserID,
                        using: UserRepository(context: modelContext)
                    )
                    completeProfileViewModel.beginEditing()
                }
            } else {
                MainTabView(authViewModel: authViewModel)
            }
        }
        .id(themeStore.selectedThemeID)
        .tint(themeStore.palette.accent)
        .animation(.easeInOut, value: authViewModel.isAuthenticated)
        .animation(.easeInOut, value: authViewModel.needsProfileCompletion)
        .onChange(of: themeStore.selectedThemeID) { _, _ in
            AppTabBarAppearance.apply(
                accent: themeStore.palette.accent,
                inactive: themeStore.palette.tabInactive
            )
        }
    }
}
