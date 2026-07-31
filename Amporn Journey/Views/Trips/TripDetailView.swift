//
//  TripDetailView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import UIKit
import SwiftData

struct TripDetailView: View {
    let item: TripListItem
    private let heroHeight: CGFloat = 260
    private let sheetOverlap: CGFloat = 28
    private let sheetTopRadius: CGFloat = 24
    private let thumbSize: CGFloat = 72
    @Bindable var viewModel: TripsViewModel
    var onDeleted: () -> Void = {}
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var showDeleteConfirm = false
    @State private var showEditTrip = false
    let sessionUserID: String?
    
    /// หลัง Edit + reload อ่านค่าใหม่จาก list VM
    private var displayedItem: TripListItem {
        viewModel.trip(id: item.id) ?? item
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .top) {
                    heroBackground
                        .frame(maxWidth: .infinity)
                        .frame(height: heroHeight)
                        .clipped()
                    heroChrome
                        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                        .padding(.top, 12)
                }
                contentSheet
                    .offset(y: -sheetOverlap)
                    .padding(.bottom, -sheetOverlap)
            }
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .confirmationDialog(
            "Delete this trip?",
            isPresented: $showDeleteConfirm,
            titleVisibility: .visible
        ) {
            Button("Delete Trip", role: .destructive) {
                viewModel.deleteTrip(id: displayedItem.id, context: modelContext)
                onDeleted()
                dismiss()
            }
            Button("Cancel", role: .cancel) { }
        }
        .navigationDestination(isPresented: $showEditTrip) {
            EditTripView(
                item: displayedItem,
                tripsViewModel: viewModel,
                sessionUserID: sessionUserID
            )
        }
    }
    
    // MARK: - Chrome
    private var heroChrome: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(AppTheme.Colors.fieldBackground.opacity(0.92)))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Back")
            Spacer()
            Menu {
                Button {
                    showEditTrip = true
                } label: {
                    Label("Edit Trip", systemImage: "pencil")
                }
                Button(role: .destructive) {
                    showDeleteConfirm = true
                } label: {
                    Label("Delete Trip", systemImage: "trash")
                }
                Button("Cancel", role: .cancel) { }
            } label: {
                Image(systemName: "ellipsis")
                    .font(.system(size: 16, weight: .semibold))
                    .rotationEffect(.degrees(90))
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                    .frame(width: 36, height: 36)
                    .background(Circle().fill(AppTheme.Colors.fieldBackground.opacity(0.92)))
            }
            .accessibilityLabel("More")
        }
    }
    
    // MARK: - Content sheet
    private var contentSheet: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 14) {
                Text(displayedItem.title)
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                VStack(alignment: .leading, spacing: 10) {
                    metaRow(icon: "mappin.and.ellipse", text: displayedItem.country)
                    metaRow(icon: "calendar", text: AppDateFormat.monthYear(displayedItem.date))
                    metaRow(icon: "location", text: displayedItem.locationName)
                }
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.top, 28)
            .padding(.bottom, 12)
            
            section(title: "Notes", body: displayedItem.notes)
            divider
            section(title: "Memories", body: displayedItem.memories)
            divider
            photosSection
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: sheetTopRadius,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: sheetTopRadius,
                style: .continuous
            )
        )
    }
    
    private var photosSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Photos (\(displayedItem.photoCount))")
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.textPrimary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    if displayedItem.photosData.isEmpty {
                        ForEach(0..<max(displayedItem.photoCount, 0), id: \.self) { _ in
                            placeholderThumb
                        }
                    } else {
                        ForEach(Array(displayedItem.photosData.enumerated()), id: \.offset) { _, data in
                            photoThumb(data: data)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        .padding(.top, 20)
        .padding(.bottom, 36)
    }
    
    @ViewBuilder
    private var heroBackground: some View {
        if let first = displayedItem.photosData.first, let image = UIImage(data: first) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: heroHeight)
                .clipped()
        } else {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [
                            AppTheme.Colors.accent.opacity(0.35),
                            AppTheme.Colors.background
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay {
                    Image(systemName: displayedItem.thumbnailSystemName)
                        .font(.system(size: 64))
                        .foregroundStyle(AppTheme.Colors.accent)
                }
        }
    }
    
    private var placeholderThumb: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(AppTheme.Colors.background)
            .frame(width: thumbSize, height: thumbSize)
            .overlay {
                Image(systemName: displayedItem.thumbnailSystemName)
                    .foregroundStyle(AppTheme.Colors.accent.opacity(0.6))
            }
    }
    
    private func photoThumb(data: Data) -> some View {
        Color.clear
            .frame(width: thumbSize, height: thumbSize)
            .overlay {
                Group {
                    if let image = UIImage(data: data) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                    } else {
                        AppTheme.Colors.background
                    }
                }
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
    private func metaRow(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14))
            Text(text)
                .font(AppTheme.Typography.subtitle)
        }
        .foregroundStyle(AppTheme.Colors.textSecondary)
    }
    
    private func section(title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)
            Text(body)
                .font(AppTheme.Typography.body)
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        .padding(.vertical, 20)
    }
    
    private var divider: some View {
        Rectangle()
            .fill(AppTheme.Colors.fieldBorder.opacity(0.85))
            .frame(height: 1)
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
    }
}

#Preview {
    NavigationStack {
        TripDetailView(
            item: TripListItem.mocks[0],
            viewModel: TripsViewModel(),
            sessionUserID: nil
        )
    }
}
