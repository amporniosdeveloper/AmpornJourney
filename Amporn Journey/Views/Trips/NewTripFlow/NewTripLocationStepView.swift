//
//  NewTripLocationStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import SwiftUI
import MapKit

struct NewTripLocationStepView: View {
    @Bindable var wizard: NewTripWizardViewModel
    @State private var isGeocoding = false
    @State private var geocodeError: String?
    
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 35.3606, longitude: 138.7274),
            span: MKCoordinateSpan(latitudeDelta: 8, longitudeDelta: 8)
        )
    )
    
    var body: some View {
        ZStack(alignment: .bottom) {
            mapLayer
            VStack(spacing: 8) {
                if isGeocoding {
                    ProgressView("Finding place name...")
                        .padding(10)
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                if let geocodeError {
                    Text(geocodeError)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .padding(.horizontal)
                }
                locationCard
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.bottom, 12)
        }
    }
    
    // MARK: - Map
    private var mapLayer: some View {
        MapReader { proxy in
            Map(position: $position, interactionModes: [.pan, .zoom]) {
                if let coordinate = wizard.draft.coordinate {
                    Annotation(wizard.draft.locationName, coordinate: coordinate) {
                        VStack(spacing: 0) {
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(AppTheme.Colors.accent)
                            Circle()
                                .fill(AppTheme.Colors.accent)
                                .frame(width: 8, height: 8)
                        }
                    }
                }
            }
            .mapStyle(.standard)
            .onTapGesture { screenPoint in
                guard let coordinate = proxy.convert(screenPoint, from: .local) else { return }
                Task {
                    await selectCoordinate(coordinate)
                }
            }
        }
    }
    
    // MARK: - Bottom card
    private var locationCard: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(wizard.draft.title.isEmpty ? "New Trip" : wizard.draft.title)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                    .lineLimit(1)
                Text(
                    wizard.draft.locationName.isEmpty
                    ? "Tap the map to drop a pin"
                    : wizard.draft.locationName
                )
                .font(AppTheme.Typography.subtitle)
                .foregroundStyle(AppTheme.Colors.textSecondary)
                .lineLimit(2)
            }
            Spacer(minLength: 8)
            Image(systemName: "heart")
                .font(.system(size: 20))
                .foregroundStyle(AppTheme.Colors.accent)
                .accessibilityHidden(true)
        }
        .padding(14)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.button))
        .shadow(color: .black.opacity(0.12), radius: 6, y: 2)
    }
    
    // MARK: - Select + reverse geocode
    @MainActor
    private func selectCoordinate(_ coordinate: CLLocationCoordinate2D) async {
        geocodeError = nil
        isGeocoding = true
        defer { isGeocoding = false }
        
        let location = CLLocation(
            latitude: coordinate.latitude,
            longitude: coordinate.longitude
        )
        do {
            let placemarks = try await CLGeocoder().reverseGeocodeLocation(location)
            let name = Self.placeName(from: placemarks.first) ?? String(
                format: "%.4f, %.4f",
                coordinate.latitude,
                coordinate.longitude
            )
            wizard.setLocation(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude,
                name: name
            )
            // เลื่อนกล้องไปที่พิน
            position = .region(
                MKCoordinateRegion(
                    center: coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.35, longitudeDelta: 0.35)
                )
            )
        } catch {
            // ยังเซ็ตพิกัดได้ — ใช้พิกัดเป็นชื่อสำรอง
            let fallback = String(
                format: "%.4f, %.4f",
                coordinate.latitude,
                coordinate.longitude
            )
            wizard.setLocation(
                latitude: coordinate.latitude,
                longitude: coordinate.longitude,
                name: fallback
            )
            geocodeError = "Could not fetch place name. Using coordinates."
        }
    }
    
    private static func placeName(from placemark: CLPlacemark?) -> String? {
        guard let placemark else { return nil }
        let parts = [
            placemark.name,
            placemark.locality,
            placemark.administrativeArea,
            placemark.country
        ]
            .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        // ลบชื่อซ้ำติดกัน
        var unique: [String] = []
        for part in parts where unique.last != part {
            unique.append(part)
        }
        return unique.isEmpty ? nil : unique.joined(separator: ", ")
    }
}

#Preview {
    NewTripLocationStepView(wizard: NewTripWizardViewModel())
}
