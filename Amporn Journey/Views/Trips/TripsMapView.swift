//
//  TripsMapView..swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI
import MapKit

struct TripsMapView: View {
    @Bindable var viewModel: TripsViewModel
    var onSelectTrip: (TripListItem) -> Void = { _ in }
    @State private var position: MapCameraPosition = .automatic     // กล้องแผนที่ — เริ่มแบบอัตโนมัติรอบพินที่มี
    @State private var themeStore = ThemeStore.shared
    
    var body: some View {
        Group {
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
            } else {
                Map(position: $position) {
                    ForEach(viewModel.filteredTrips) { item in
                        Annotation(item.title, coordinate: item.coordinate) {
                            TripMapPin(item: item) {
                                viewModel.toggleFavorite(id: item.id)
                            }
                            .onTapGesture {
                                onSelectTrip(item)
                            }
                        }
                    }

                    // เส้นประเชื่อมตามลำดับวันที่ (เก่า → ใหม่ = ทิศทางท่องเที่ยว)
                    if viewModel.filteredTrips.count >= 2 {
                        MapPolyline(coordinates: routeCoordinates)
                            .stroke(
                                AppTheme.Colors.accent,
                                style: StrokeStyle(lineWidth: 2, dash: [6, 4])
                            )
                    }
                }
                .mapStyle(.standard)
                .onChange(of: viewModel.filteredTrips) { _, _ in
                    position = .automatic
                }
            }
        }
    }

    /// เรียงเก่า→ใหม่ สำหรับเส้นทาง (คนละ sort กับ list ที่ใหม่สุดบน)
    private var routeCoordinates: [CLLocationCoordinate2D] {
        viewModel.filteredTrips
            .sorted { $0.date < $1.date }
            .map(\.coordinate)
    }
}

#Preview {
    TripsMapView(viewModel: TripsViewModel())
}
