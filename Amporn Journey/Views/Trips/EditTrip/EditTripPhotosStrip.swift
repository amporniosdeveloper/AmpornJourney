//
//  EditTripPhotosStrip.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 25/7/2569 BE.
//
import SwiftUI
import PhotosUI
import UIKit

struct EditTripPhotosStrip: View {
    @Binding var photosData: [Data]
    @State private var pickerItems: [PhotosPickerItem] = []
    @State private var isLoading = false
    private let maxPhotoCount = 20
    private let thumbSize: CGFloat = 72
    private var remainingSlots: Int {
        max(0, maxPhotoCount - photosData.count)
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(Array(photosData.enumerated()), id: \.offset) { index, data in
                    thumb(data: data, index: index)
                }
                if remainingSlots > 0 {
                    PhotosPicker(
                        selection: $pickerItems,
                        maxSelectionCount: remainingSlots,
                        matching: .images
                    ) {
                        Image(systemName: "plus")
                            .font(.system(size: 22, weight: .medium))
                            .foregroundStyle(AppTheme.Colors.textSecondary)
                            .frame(width: thumbSize, height: thumbSize)
                            .background(AppTheme.Colors.fieldBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                    .disabled(isLoading)
                }
            }
        }
        .onChange(of: pickerItems) { _, items in
            Task { await loadPhotos(from: items) }
        }
    }
    
    private func thumb(data: Data, index: Int) -> some View {
        Color.clear
            .frame(width: thumbSize, height: thumbSize)
            .overlay {
                if let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    AppTheme.Colors.background
                }
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(alignment: .topTrailing) {
                Button {
                    photosData.remove(at: index)
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 16))
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.white, .black.opacity(0.55))
                }
                .buttonStyle(.plain)
                .offset(x: 4, y: -4)
            }
    }
    
    @MainActor
    private func loadPhotos(from items: [PhotosPickerItem]) async {
        guard !items.isEmpty, remainingSlots > 0 else { return }
        isLoading = true
        defer {
            isLoading = false
            pickerItems = []
        }
        
        var loaded: [Data] = []
        for item in items {
            if let photo = try? await item.loadTransferable(type: TransferableImageData.self),
               let image = UIImage(data: photo.data),
               let jpeg = image.jpegData(compressionQuality: 0.85) {
                loaded.append(jpeg)
            }
        }
        let slots = remainingSlots
        guard slots > 0, !loaded.isEmpty else { return }
        photosData.append(contentsOf: loaded.prefix(slots))
    }
}
