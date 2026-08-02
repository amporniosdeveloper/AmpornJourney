//
//  EditProfileForm.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI
import PhotosUI

struct EditProfileForm: View {
    @Bindable var viewModel: ProfileViewModel
    @State private var pickerItem: PhotosPickerItem?
    @State private var themeStore = ThemeStore.shared

    var body: some View {
        VStack(spacing: AppTheme.Spacing.field) {
            PhotosPicker(selection: $pickerItem, matching: .images) {
                ProfileAvatarView(
                    data: viewModel.draftAvatarData,
                    size: 110,
                    showsCameraBadge: true
                )
            }
            .buttonStyle(.plain)
            .onChange(of: pickerItem) { _, item in
                Task { await loadAvatar(from: item) }
            }
            labeled(themeStore.text(.authName)) {
                FormTextField(
                    placeholder: themeStore.text(.authName),
                    text: $viewModel.draftName
                )
            }
            labeled(themeStore.text(.authEmail)) {
                FormTextField(
                    placeholder: themeStore.text(.authEmail),
                    text: $viewModel.draftEmail
                )
            }
            labeled(themeStore.text(.profileBio)) {
                FormTextField(
                    placeholder: themeStore.text(.profileBio),
                    text: $viewModel.draftBio
                )
            }
            labeled(themeStore.text(.profileMemberSince)) {
                Text(AppDateFormat.monthYear(viewModel.memberSince))
                    .font(AppTheme.Typography.body)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .frame(height: AppTheme.Spacing.buttonHeight)
                    .background(AppTheme.Colors.fieldBackground.opacity(0.7))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                            .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                    )
            }
            labeled(themeStore.text(.profileDateOfBirth)) {
                DatePicker(
                    "",
                    selection: $viewModel.draftDateOfBirth,
                    displayedComponents: [.date]
                )
                .labelsHidden()
                .datePickerStyle(.compact)
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: AppTheme.Spacing.buttonHeight)
                .background(AppTheme.Colors.fieldBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                        .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
            }
        }
    }

    private func labeled<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)
            content()
        }
    }

    @MainActor
    private func loadAvatar(from item: PhotosPickerItem?) async {
        guard let item else { return }
        if let photo = try? await item.loadTransferable(type: TransferableImageData.self) {
            if let image = UIImage(data: photo.data),
               let jpeg = image.jpegData(compressionQuality: 0.85) {
                viewModel.draftAvatarData = jpeg
            } else {
                viewModel.draftAvatarData = photo.data
            }
        }
        pickerItem = nil
    }
}
