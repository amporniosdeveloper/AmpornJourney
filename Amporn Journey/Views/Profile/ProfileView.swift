//
//  ProfileView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
//
//  ProfileView.swift
//  Amporn Journey
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProfileViewModel()
    @State private var showEdit = false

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
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showEdit) {
                EditProfileView(viewModel: viewModel)
            }
            .onAppear {
                viewModel.load(using: UserRepository(context: modelContext))
            }
        }
    }
}

#Preview {
    ProfileView()
        .modelContainer(for: [User.self, Trip.self, DiaryEntry.self], inMemory: true)
}
