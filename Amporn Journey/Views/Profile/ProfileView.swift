//
//  ProfileView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var authViewModel: AuthViewModel
    @State private var viewModel = ProfileViewModel()
    @State private var showEdit = false
    @State private var themeStore = ThemeStore.shared
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                    ProfileCardView(
                        name: viewModel.name,
                        bio: viewModel.bio,
                        email: viewModel.email,
                        memberSince: viewModel.memberSince,
                        dateOfBirth: viewModel.dateOfBirth,
                        avatarData: viewModel.avatarData
                    ) {
                        viewModel.beginEditing()
                        showEdit = true
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                .padding(.vertical, 20)
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle(themeStore.text(.profileTitle))
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showEdit) {
                EditProfileView(
                    mode: .edit,
                    sessionUserID: authViewModel.currentUserID,
                    authViewModel: authViewModel,
                    viewModel: viewModel
                )            }
            .onAppear {
                viewModel.load(
                    sessionUserID: authViewModel.currentUserID,
                    using: UserRepository(context: modelContext)
                )
            }
        }
    }
}

#Preview {
    ProfileView(authViewModel: AuthViewModel())
        .modelContainer(for: [User.self, Trip.self, DiaryEntry.self], inMemory: true)
}
