//
//  TripDetailView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct TripDetailView: View {
    let item: TripListItem
    @Bindable var viewModel: TripsViewModel
    var onDeleted: () -> Void = {}

    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteConfirm = false
    @State private var showEditStub = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // MARK: Hero image (MVP: gradient + symbol)
                ZStack(alignment: .bottom) {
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
                        .frame(height: 220)
                        .overlay {
                            Image(systemName: item.thumbnailSystemName)
                                .font(.system(size: 64))
                                .foregroundStyle(AppTheme.Colors.accent)
                        }

                    // การ์ดขาวทับล่าง hero — ตาม design
                    VStack(alignment: .leading, spacing: 12) {
                        Text(item.title)
                            .font(AppTheme.Typography.title)
                            .foregroundStyle(AppTheme.Colors.textPrimary)

                        metaRow(icon: "mappin.and.ellipse", text: item.country)
                        metaRow(icon: "calendar", text: AppDateFormat.monthYear(item.date))
                        metaRow(icon: "location", text: item.locationName)
                    }
                    .padding(AppTheme.Spacing.screenHorizontal)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(AppTheme.Colors.fieldBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                    .offset(y: 40)
                }
                .padding(.bottom, 48)

                section(title: "Notes", body: item.notes)
                divider
                section(title: "Memories", body: item.memories)
                divider

                // Photos
                VStack(alignment: .leading, spacing: 12) {
                    Text("Photos (\(item.photoCount))")
                        .font(AppTheme.Typography.button)
                        .foregroundStyle(AppTheme.Colors.textPrimary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(0..<min(3, item.photoCount), id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(AppTheme.Colors.background)
                                    .frame(width: 72, height: 72)
                                    .overlay {
                                        Image(systemName: item.thumbnailSystemName)
                                            .foregroundStyle(AppTheme.Colors.accent.opacity(0.6))
                                    }
                            }
                            if item.photoCount > 3 {
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(AppTheme.Colors.background)
                                    .frame(width: 72, height: 72)
                                    .overlay {
                                        Text("+\(item.photoCount - 3)")
                                            .font(AppTheme.Typography.link)
                                            .foregroundStyle(AppTheme.Colors.textSecondary)
                                    }
                            }
                        }
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                .padding(.bottom, 32)
            }
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        showEditStub = true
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
                        .rotationEffect(.degrees(90))
                }
            }
        }
        .confirmationDialog(
            "Delete this trip?",
            isPresented: $showDeleteConfirm,
            titleVisibility: .visible
        ) {
            Button("Delete Trip", role: .destructive) {
                viewModel.deleteTrip(id: item.id)
                onDeleted()
                dismiss()
            }
            Button("Cancel", role: .cancel) { }
        }
        .alert("Edit Trip", isPresented: $showEditStub) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Edit flow comes in a later task (see design 07-edit-trip).")
        }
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
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.textPrimary)
            Text(body)
                .font(AppTheme.Typography.body)
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        .padding(.vertical, 16)
    }

    private var divider: some View {
        Rectangle()
            .fill(AppTheme.Colors.fieldBorder)
            .frame(height: 1)
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
    }
}

#Preview {
    NavigationStack {
        TripDetailView(
            item: TripListItem.mocks[0],
            viewModel: TripsViewModel()
        )
    }
}
