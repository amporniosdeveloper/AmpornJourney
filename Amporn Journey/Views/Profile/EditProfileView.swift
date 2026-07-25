//
//  EditProfileView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI
import SwiftData

struct EditProfileView: View {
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
                    title: "Save",
                    action: save,
                    isEnabled: viewModel.canSave
                )
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.vertical, 20)
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel") { dismiss() }
                    .foregroundStyle(AppTheme.Colors.textPrimary)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save", action: save)
                    .foregroundStyle(AppTheme.Colors.accent)
                    .disabled(!viewModel.canSave)
            }
        }
    }

    private func save() {
        viewModel.save(using: UserRepository(context: modelContext))
        if viewModel.errorMessage == nil {
            dismiss()
        }
    }
}
