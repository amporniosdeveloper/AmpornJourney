//
//  NewTripLocationStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import SwiftUI
import MapKit

private struct PlaceSearchResult: Identifiable {
    let id = UUID()
    let mapItem: MKMapItem

    var title: String {
        mapItem.name
            ?? mapItem.placemark.locality
            ?? mapItem.placemark.country
            ?? "Place"
    }

    var subtitle: String {
        let parts = [
            mapItem.placemark.locality,
            mapItem.placemark.administrativeArea,
            mapItem.placemark.country
        ]
            .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        var unique: [String] = []
        for part in parts where unique.last != part {
            unique.append(part)
        }
        return unique.joined(separator: ", ")
    }
}

struct NewTripLocationStepView: View {
    @Bindable var wizard: NewTripWizardViewModel
    @State private var themeStore = ThemeStore.shared
    @State private var searchText = ""
    @State private var searchResults: [PlaceSearchResult] = []
    @State private var isSearching = false
    @State private var isGeocoding = false
    @State private var locationError: String?
    @FocusState private var isSearchFocused: Bool

    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 35.3606, longitude: 138.7274),
            span: MKCoordinateSpan(latitudeDelta: 8, longitudeDelta: 8)
        )
    )

    var body: some View {
        VStack(spacing: 10) {
            searchBar

            if !searchResults.isEmpty {
                searchResultsList
            }

            ZStack(alignment: .bottom) {
                mapLayer
                VStack(spacing: 8) {
                    if isGeocoding || isSearching {
                        ProgressView(themeStore.text(.newTripLocationFinding))
                            .padding(10)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    if let locationError {
                        Text(locationError)
                            .font(.footnote)
                            .foregroundStyle(.red)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    locationCard
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 12)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    // MARK: - Search

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppTheme.Colors.textSecondary)

            TextField(
                themeStore.text(.newTripLocationSearchPlaceholder),
                text: $searchText
            )
            .textInputAutocapitalization(.words)
            .disableAutocorrection(true)
            .focused($isSearchFocused)
            .submitLabel(.search)
            .onSubmit {
                Task { await searchPlaces() }
            }

            if !searchText.isEmpty {
                Button {
                    searchText = ""
                    searchResults = []
                    locationError = nil
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
        .padding(.horizontal, 4)
    }

    private var searchResultsList: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                ForEach(searchResults) { result in
                    Button {
                        Task { await selectSearchResult(result) }
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(result.title)
                                .font(AppTheme.Typography.body)
                                .foregroundStyle(AppTheme.Colors.textPrimary)
                            if !result.subtitle.isEmpty {
                                Text(result.subtitle)
                                    .font(AppTheme.Typography.subtitle)
                                    .foregroundStyle(AppTheme.Colors.textSecondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                    }
                    .buttonStyle(.plain)

                    Divider().padding(.leading, 12)
                }
            }
        }
        .frame(maxHeight: 160)
        .background(AppTheme.Colors.fieldBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
        .padding(.horizontal, 4)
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
                searchResults = []
                Task { await selectCoordinate(coordinate) }
            }
        }
    }

    // MARK: - Bottom card

    private var locationCard: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(
                    wizard.draft.title.isEmpty
                        ? themeStore.text(.newTripTitle)
                        : wizard.draft.title
                )
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.textPrimary)
                .lineLimit(1)

                Text(
                    wizard.draft.locationName.isEmpty
                        ? themeStore.text(.newTripLocationTapHint)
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

    // MARK: - Search action

    @MainActor
    private func searchPlaces() async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            searchResults = []
            return
        }

        locationError = nil
        isSearching = true
        defer { isSearching = false }

        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        request.resultTypes = [.address, .pointOfInterest]

        do {
            let response = try await MKLocalSearch(request: request).start()
            let results = response.mapItems.prefix(5).map(PlaceSearchResult.init)
            searchResults = Array(results)
            if searchResults.isEmpty {
                locationError = themeStore.text(.newTripLocationNoResults)
            }
        } catch {
            searchResults = []
            locationError = themeStore.text(.errorLocationSearchFailed)
        }
    }

    @MainActor
    private func selectSearchResult(_ result: PlaceSearchResult) async {
        let coordinate = result.mapItem.placemark.coordinate
        let name = [result.title, result.subtitle]
            .filter { !$0.isEmpty }
            .joined(separator: ", ")

        applyLocation(
            coordinate: coordinate,
            name: name.isEmpty ? result.title : name,
            country: result.mapItem.placemark.country,
            spanDelta: 4
        )
        searchResults = []
        searchText = result.title
        isSearchFocused = false
    }

    // MARK: - Select + reverse geocode

    @MainActor
    private func selectCoordinate(_ coordinate: CLLocationCoordinate2D) async {
        locationError = nil
        isGeocoding = true
        defer { isGeocoding = false }

        let location = CLLocation(
            latitude: coordinate.latitude,
            longitude: coordinate.longitude
        )
        do {
            let placemarks = try await CLGeocoder().reverseGeocodeLocation(location)
            let placemark = placemarks.first
            let name = Self.placeName(from: placemark) ?? String(
                format: "%.4f, %.4f",
                coordinate.latitude,
                coordinate.longitude
            )
            applyLocation(
                coordinate: coordinate,
                name: name,
                country: placemark?.country,
                spanDelta: 0.35
            )
        } catch {
            let fallback = String(
                format: "%.4f, %.4f",
                coordinate.latitude,
                coordinate.longitude
            )
            applyLocation(
                coordinate: coordinate,
                name: fallback,
                country: nil,
                spanDelta: 0.35
            )
            locationError = themeStore.text(.errorLocationGeocodeFailed)
        }
    }

    private func applyLocation(
        coordinate: CLLocationCoordinate2D,
        name: String,
        country: String?,
        spanDelta: CLLocationDegrees
    ) {
        wizard.setLocation(
            latitude: coordinate.latitude,
            longitude: coordinate.longitude,
            name: name
        )

        if let country,
           !country.isEmpty,
           wizard.draft.country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            var updated = wizard.draft
            updated.country = country
            wizard.draft = updated
        }

        position = .region(
            MKCoordinateRegion(
                center: coordinate,
                span: MKCoordinateSpan(
                    latitudeDelta: spanDelta,
                    longitudeDelta: spanDelta
                )
            )
        )
        locationError = nil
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
