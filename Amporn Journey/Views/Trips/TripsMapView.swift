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

    // กล้องแผนที่ — เริ่มแบบอัตโนมัติรอบพินที่มี
    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        Group {
            if viewModel.filteredTrips.isEmpty {
                ContentUnavailableView(
                    "No Trips on Map",
                    systemImage: "map",
                    description: Text("Try clearing search or favorites filter.")
                )
            } else {
                Map(position: $position) {
                    // พินแต่ละทริป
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
                .mapStyle(.standard) // MVP; ทีหลังปรับตาม theme ได้
                .onChange(of: viewModel.filteredTrips) { _, _ in
                    // กรองใหม่แล้วให้กล้องปรับรอบพินที่เหลือ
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
