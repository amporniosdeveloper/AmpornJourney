//
//  DiaryTimelineView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
////
//  DiaryTimelineView.swift
//  Amporn Journey
//
import SwiftUI
import SwiftData

struct DiaryTimelineView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var diaryViewModel = DiaryViewModel()
    @State private var tripsViewModel = TripsViewModel()
    @State private var selectedTrip: TripListItem?
    @Bindable var authViewModel: AuthViewModel
    @State private var themeStore = ThemeStore.shared
    
    var body: some View {
        NavigationStack {
            VStack(spacing: AppTheme.Spacing.field) {
                filterPicker
                    .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                    .padding(.top, 8)
                if diaryViewModel.isEmpty {
                    ContentUnavailableView(
                        themeStore.text(.emptyDiaryTitle),
                        systemImage: "book.closed",
                        description: Text(
                            diaryViewModel.filter == .favorites
                                ? themeStore.text(.emptyDiaryFavorites)
                                : themeStore.text(.emptyDiarySubtitle)
                        )
                    )
                    .frame(maxHeight: .infinity)
                } else {
                    ScrollView {
                        timelineCard
                            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                            .padding(.bottom, 24)
                    }
                }
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("Diary")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(item: $selectedTrip) { trip in
                TripDetailView(
                    item: trip,
                    viewModel: tripsViewModel,
                    onDeleted: {
                        selectedTrip = nil
                        reloadAll()
                    },
                    sessionUserID: authViewModel.currentUserID
                )
            }
            .onAppear {
                reloadAll()
            }
        }
    }
    
    // MARK: - Filter (All / Favorites ตาม design)
    private var filterPicker: some View {
        HStack(spacing: 10) {
            ForEach(DiaryFilter.allCases) { filter in
                Button {
                    diaryViewModel.filter = filter
                } label: {
                    Text(filter.rawValue)
                        .font(AppTheme.Typography.link)
                        .foregroundStyle(
                            diaryViewModel.filter == filter
                            ? Color.white
                            : AppTheme.Colors.textSecondary
                        )
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            diaryViewModel.filter == filter
                            ? AppTheme.Colors.accent
                            : Color.clear
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
    }
    
    // MARK: - Timeline card
    private var timelineCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(diaryViewModel.sections) { section in
                sectionBlock(section)
            }
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 14)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 2)
    }
    
    private func sectionBlock(_ section: DiaryMonthSection) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(Array(section.items.enumerated()), id: \.element.id) { index, item in
                HStack(alignment: .top, spacing: 12) {
                    timelineRail(
                        showTitle: index == 0,
                        title: section.title,
                        isLastInSection: index == section.items.count - 1,
                        isLastSection: section.id == diaryViewModel.sections.last?.id
                    )
                    DiaryTimelineRow(item: item)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedTrip = item
                        }
                }
                .padding(.bottom, 16)
            }
        }
    }
    
    /// เส้น + จุด + หัวข้อเดือน (แถวแรกของ section)
    private func timelineRail(
        showTitle: Bool,
        title: String,
        isLastInSection: Bool,
        isLastSection: Bool
    ) -> some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(spacing: 0) {
                Circle()
                    .stroke(AppTheme.Colors.accent, lineWidth: 2)
                    .frame(width: 10, height: 10)
                
                Rectangle()
                    .fill(AppTheme.Colors.accent.opacity(0.5))
                    .frame(width: 2)
                    .frame(maxHeight: .infinity)
                    .opacity(isLastInSection && isLastSection ? 0 : 1)
            }
            .frame(width: 10)
            if showTitle {
                Text(title)
                    .font(AppTheme.Typography.link)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .frame(width: 72, alignment: .leading)
            } else {
                Color.clear.frame(width: 72)
            }
        }
    }
    
    private func reloadAll() {
        let sessionID = authViewModel.currentUserID
        diaryViewModel.reload(from: modelContext, sessionUserID: sessionID)
        tripsViewModel.reload(from: modelContext, sessionUserID: sessionID)
    }
}

#Preview {
    DiaryTimelineView(authViewModel: AuthViewModel())
        .modelContainer(for: [User.self, Trip.self, DiaryEntry.self], inMemory: true)
}
