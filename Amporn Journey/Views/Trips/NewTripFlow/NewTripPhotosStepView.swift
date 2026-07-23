//
//  NewTripPhotosStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//
//
//  NewTripPhotosStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//

import SwiftUI
import PhotosUI
import UIKit

struct NewTripPhotosStepView: View {
    @Bindable var wizard: NewTripWizardViewModel

    @State private var pickerItems: [PhotosPickerItem] = []
    @State private var isLoading = false

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10),
        count: 3
    )

    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.section) {

                // MARK: - Add Photos hero
                PhotosPicker(
                    selection: $pickerItems,
                    maxSelectionCount: 20,
                    matching: .images
                ) {
                    VStack(spacing: 12) {
                        Image(systemName: "camera.fill")
                            .font(.system(size: 36))
                            .foregroundStyle(AppTheme.Colors.accent)

                        Text("Add Photos")
                            .font(AppTheme.Typography.button)
                            .foregroundStyle(AppTheme.Colors.textPrimary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 140)
                    .background(AppTheme.Colors.fieldBackground)
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                            .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)

                if isLoading {
                    ProgressView("Loading photos...")
                        .tint(AppTheme.Colors.accent)
                }

                // MARK: - Grid 3 columns
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(Array(wizard.draft.photoData.enumerated()), id: \.offset) { index, data in
                        photoCell(data: data, index: index)
                    }

                    PhotosPicker(
                        selection: $pickerItems,
                        maxSelectionCount: 20,
                        matching: .images
                    ) {
                        Image(systemName: "plus")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundStyle(AppTheme.Colors.accent)
                            .frame(maxWidth: .infinity)
                            .aspectRatio(1, contentMode: .fit)
                            .background(AppTheme.Colors.fieldBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.bottom, 16)
        }
        .onChange(of: pickerItems) { _, newItems in
            Task {
                await loadPhotos(from: newItems)
            }
        }
    }

    private func photoCell(data: Data, index: Int) -> some View {
        ZStack(alignment: .topTrailing) {
            Group {
                if let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    AppTheme.Colors.fieldBackground
                }
            }
            .frame(maxWidth: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Button {
                wizard.removePhotoData(at: index)
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 22))
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, AppTheme.Colors.accent)
                    .padding(4)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Remove photo")
        }
    }

    // MARK: - Load จาก PhotosPicker (จุดที่แก้)
    @MainActor
    private func loadPhotos(from items: [PhotosPickerItem]) async {
        guard !items.isEmpty else { return }
        isLoading = true
        defer {
            isLoading = false
            pickerItems = []
        }

        var loaded: [Data] = []
//        for item in items {
//            // ใช้ TransferableImageData — Data.self มักได้ nil
//            if let photo = try? await item.loadTransferable(type: TransferableImageData.self) {
//                loaded.append(photo.data)
//            } else if let data = try? await item.loadTransferable(type: Data.self) {
//                // fallback
//                loaded.append(data)
//            }
//        }
        
        for item in items {
            if let photo = try? await item.loadTransferable(type: TransferableImageData.self) {
                if let image = UIImage(data: photo.data),
                   let jpeg = image.jpegData(compressionQuality: 0.85) {
                    loaded.append(jpeg)
                } else {
                    loaded.append(photo.data)
                }
            } else if let data = try? await item.loadTransferable(type: Data.self) {
                if let image = UIImage(data: data),
                   let jpeg = image.jpegData(compressionQuality: 0.85) {
                    loaded.append(jpeg)
                } else {
                    loaded.append(data)
                }
            }
        }
        
        print("items:", items.count, "loaded:", loaded.count)

        if !loaded.isEmpty {
            wizard.addPhotoDataList(loaded)
        }
    }
}

#Preview {
    NewTripPhotosStepView(wizard: NewTripWizardViewModel())
        .background(AppTheme.Colors.background)
}
