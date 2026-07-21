//
//  TripHomeView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 21/7/2569 BE.
//
//

import SwiftUI

struct TripsHomeView: View {
    @State private var canvasMode: TripsCanvasMode = .list
    @State private var showNewTripStub = false
    @State private var tripsViewModel = TripsViewModel()
    @State private var selectedTrip: TripListItem?

    private enum TripsCanvasMode: String, CaseIterable {
        case list = "List"
        case map = "Map"
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                VStack(spacing: AppTheme.Spacing.section) {

                    Picker("Canvas", selection: $canvasMode) {
                        ForEach(TripsCanvasMode.allCases, id: \.self) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, AppTheme.Spacing.screenHorizontal)

                    if tripsViewModel.isSearchVisible {
                        TextField("Search trips", text: $tripsViewModel.searchText)
                            .textFieldStyle(.plain)
                            .padding(12)
                            .background(AppTheme.Colors.fieldBackground)
                            .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
                            .overlay(
                                RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                                    .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                            )
                            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                    }

                    Group {
                        switch canvasMode {
                        case .list:
                            TripsListView(viewModel: tripsViewModel) { item in
                                selectedTrip = item
                            }
                        case .map:
                            TripsMapView(viewModel: tripsViewModel) { item in
                                selectedTrip = item
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }

                // FAB ซ่อนตอนอยู่หน้า Detail (selectedTrip ไม่ nil)
                if selectedTrip == nil {
                    Button {
                        showNewTripStub = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 56, height: 56)
                            .background(AppTheme.Colors.accent)
                            .clipShape(Circle())
                            .shadow(color: .black.opacity(0.15), radius: 6, y: 3)
                    }
                    .padding(.trailing, AppTheme.Spacing.screenHorizontal)
                    .padding(.bottom, 24)
                    .accessibilityLabel("New Trip")
                }
            }
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle(canvasMode == .map ? "Map" : "Trips")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        tripsViewModel.toggleSearchVisibility()
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        tripsViewModel.toggleFavoritesFilter()
                    } label: {
                        Image(systemName: tripsViewModel.showFavoritesOnly ? "heart.fill" : "heart")
                            .foregroundStyle(AppTheme.Colors.accent)
                    }
                    .accessibilityLabel("Favorites filter")
                }
            }
            .sheet(isPresented: $showNewTripStub) {
                VStack(spacing: 16) {
                    Text("New Trip Wizard")
                        .font(AppTheme.Typography.title)
                    Text("Coming in Epic 4")
                        .font(AppTheme.Typography.subtitle)
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                    Button("Close") { showNewTripStub = false }
                        .font(AppTheme.Typography.link)
                        .foregroundStyle(AppTheme.Colors.accent)
                }
                .padding()
                .presentationDetents([.medium])
            }
            // ⬇⬇ Task 3.4: push Trip Detail เมื่อ selectedTrip มีค่า
            .navigationDestination(item: $selectedTrip) { trip in
                TripDetailView(item: trip, viewModel: tripsViewModel) {
                    selectedTrip = nil
                }
            }
        }
    }
}

#Preview {
    TripsHomeView()
}
