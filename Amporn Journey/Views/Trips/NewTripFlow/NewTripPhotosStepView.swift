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
    
    private let maxPhotoCount = 20
    
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10),
        count: 3
    )
    
    private var hasPhotos: Bool {
        !wizard.draft.photoData.isEmpty
    }
    
    private var remainingSlots: Int {
        max(0, maxPhotoCount - wizard.draft.photoData.count)
    }
    
    private var canAddMore: Bool {
        remainingSlots > 0
    }
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: AppTheme.Spacing.section) {
                    
                    if !hasPhotos {
                        PhotosPicker(
                            selection: $pickerItems,
                            maxSelectionCount: remainingSlots,
                            matching: .images
                        ) {
                            addPhotosHeroLabel
                        }
                        .buttonStyle(.plain)
                        .disabled(isLoading)
                        .opacity(isLoading ? 0.6 : 1)
                    } else {
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(Array(wizard.draft.photoData.enumerated()), id: \.offset) { index, data in
                                photoCell(data: data, index: index)
                            }
                        }
                        
                        if canAddMore {
                            PhotosPicker(
                                selection: $pickerItems,
                                maxSelectionCount: remainingSlots,
                                matching: .images
                            ) {
                                Text("Add more")
                                    .font(AppTheme.Typography.button)
                                    .foregroundStyle(AppTheme.Colors.accent)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: AppTheme.Spacing.buttonHeight)
                                    .background(AppTheme.Colors.fieldBackground)
                                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                                            .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                                    )
                            }
                            .buttonStyle(.plain)
                            .disabled(isLoading)
                            .opacity(isLoading ? 0.6 : 1)
                        }
                    }
                    
                    if isLoading {
                        ProgressView("Loading photos...")
                            .tint(AppTheme.Colors.accent)
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                .padding(.bottom, 16)
            }
            
            if hasPhotos {
                photoSelectionTray
            }
        }
        .onChange(of: pickerItems) { _, newItems in
            Task {
                await loadPhotos(from: newItems)
            }
        }
    }
    
    private var addPhotosHeroLabel: some View {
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
    
    private var photoSelectionTray: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("\(wizard.draft.photoData.count)/\(maxPhotoCount)")
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(Array(wizard.draft.photoData.enumerated()), id: \.offset) { index, data in
                        trayThumb(data: data, index: index)
                    }
                }
            }
        }
        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        .padding(.vertical, 12)
        .background(AppTheme.Colors.fieldBackground)
        .overlay(alignment: .top) {
            Divider()
        }
    }
    
    private func trayThumb(data: Data, index: Int) -> some View {
        ZStack(alignment: .topTrailing) {
            Group {
                if let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    AppTheme.Colors.background
                }
            }
            .frame(width: 56, height: 56)
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Button {
                wizard.removePhotoData(at: index)
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 16))
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.white, .black.opacity(0.6))
            }
            .buttonStyle(.plain)
            .offset(x: 4, y: -4)
            .accessibilityLabel("Remove photo")
        }
    }
    
    private func photoCell(data: Data, index: Int) -> some View {
        ZStack(alignment: .topLeading) {
            // บังคับช่องให้เป็นสี่เหลี่ยมจัตุรัสก่อน แล้วค่อยใส่รูป
            Color.clear
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    Group {
                        if let image = UIImage(data: data) {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                        } else {
                            AppTheme.Colors.fieldBackground
                        }
                    }
                }
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // เลขลำดับ
            Text("\(index + 1)")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.black)
                .frame(width: 22, height: 22)
                .background(Circle().fill(.white))
                .padding(6)
            
            // ปุ่มลบ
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
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
            .accessibilityLabel("Remove photo")
        }
    }
    
    @MainActor
    private func loadPhotos(from items: [PhotosPickerItem]) async {
        guard !items.isEmpty else { return }
        isLoading = true
        defer {
            isLoading = false
            pickerItems = []
        }
        
        var loaded: [Data] = []
        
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
        
        let slots = remainingSlots
        guard slots > 0, !loaded.isEmpty else { return }
        wizard.addPhotoDataList(Array(loaded.prefix(slots)))
    }
}

#Preview {
    NewTripPhotosStepView(wizard: NewTripWizardViewModel())
        .background(AppTheme.Colors.background)
}
