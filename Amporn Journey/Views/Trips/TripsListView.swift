//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct TripsListView: View {
    @Bindable var viewModel: TripsViewModel
    /// ทีหลัง 3.4: แตะการ์ดแล้วส่ง id ออกไปให้ parent navigate
    var onSelectTrip: (TripListItem) -> Void = { _ in }

    var body: some View {
        VStack(spacing: 0) {
         
            if viewModel.filteredTrips.isEmpty {
                ContentUnavailableView(
                    "No Trips",
                    systemImage: "suitcase",
                    description: Text(
                        viewModel.showFavoritesOnly
                            ? "No favorites yet."
                            : "Add a trip with the + button."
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
