//
//  EditProfileView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI
import SwiftData

struct EditProfileView: View {
    let mode: ProfileMode
    let sessionUserID: String?
    var authViewModel: AuthViewModel?
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Bindable var viewModel: ProfileViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.section) {
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                EditProfileForm(viewModel: viewModel)
                PrimaryButton(
                    title: mode == .complete ? "Save & Continue" : "Save",
                    action: save,
                    isEnabled: viewModel.canSave(mode: mode)
                )
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.vertical, 20)
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationTitle(mode.navigationTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                if mode == .edit {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(AppTheme.Colors.textPrimary)
                } else {
                    Button("Log out") { authViewModel?.logout() }
                        .foregroundStyle(AppTheme.Colors.accent)
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button(mode == .complete ? "Done" : "Save", action: save)
                    .foregroundStyle(AppTheme.Colors.accent)
                    .disabled(!viewModel.canSave(mode: mode))
            }
        }
    }
    
    private func save() {
        let sessionID = authViewModel?.currentUserID
        // Edit mode may not pass authViewModel — ProfileView should pass it (see below)
        viewModel.save(
            sessionUserID: sessionID,
            mode: mode,
            using: UserRepository(context: modelContext)
        )
        guard viewModel.errorMessage == nil else { return }
        switch mode {
        case .edit:
            dismiss()
        case .complete:
            authViewModel?.markProfileCompleted()
        }
    }
}
