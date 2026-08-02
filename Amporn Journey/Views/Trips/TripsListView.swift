//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct TripsListView: View {
    @Bindable var viewModel: TripsViewModel
    var onSelectTrip: (TripListItem) -> Void = { _ in }
    @State private var themeStore = ThemeStore.shared

    var body: some View {
        VStack(spacing: 0) {
            if viewModel.filteredTrips.isEmpty {
                ContentUnavailableView(
                    themeStore.text(.emptyTripsTitle),
                    systemImage: "suitcase",
                    description: Text(
                        viewModel.showFavoritesOnly
                            ? themeStore.text(.emptyTripsFavorites)
                            : themeStore.text(.emptyTripsSubtitle)
                    )
                )
                .frame(maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.filteredTrips) { item in
                            TripCard(item: item) {
                                viewModel.toggleFavorite(id: item.id)
                            }
                            .onTapGesture { onSelectTrip(item) }
                            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                        }
                    }
                    .padding(.bottom, 88) // เผื่อไม่ให้การ์ดสุดท้ายถูก FAB บัง
                }
            }
        }
    }
}
