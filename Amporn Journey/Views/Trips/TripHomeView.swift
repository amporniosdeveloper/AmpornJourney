//
//  TripHomeView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 21/7/2569 BE.
//
import SwiftUI
import SwiftData

struct TripsHomeView: View {
    @State private var canvasMode: TripsCanvasMode = .list
    @State private var showNewTripStub = false
    @State private var tripsViewModel = TripsViewModel()
    @State private var selectedTrip: TripListItem?
    @Environment(\.modelContext) private var modelContext
    @Bindable var authViewModel: AuthViewModel
    @State private var themeStore = ThemeStore.shared
    
    private enum TripsCanvasMode: CaseIterable {
        case list, map
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                VStack(spacing: AppTheme.Spacing.section) {
                    Picker("Canvas", selection: $canvasMode) {
                        ForEach(TripsCanvasMode.allCases, id: \.self) { mode in
                            Text(mode == .list ? themeStore.text(.tripsList) : themeStore.text(.tripsMap))
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                    
                    if tripsViewModel.isSearchVisible {
                        TextField(themeStore.text(.tripsSearchPlaceholder), text: $tripsViewModel.searchText)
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
            .navigationTitle(
                canvasMode == .map
                ? themeStore.text(.tripsMapTitle)
                : themeStore.text(.tripsTitle)
            )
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
                NewTripWizardView(
                    sessionUserID: authViewModel.currentUserID,
                    tripsViewModel: tripsViewModel
                )
            }
            .onAppear {
                tripsViewModel.reload(
                    from: modelContext,
                    sessionUserID: authViewModel.currentUserID
                )
            }
            .navigationDestination(item: $selectedTrip) { trip in
                TripDetailView(
                    item: trip,
                    viewModel: tripsViewModel,
                    onDeleted: {
                        selectedTrip = nil
                    },
                    sessionUserID: authViewModel.currentUserID
                )
            }
        }
    }
}

#Preview {
    TripsHomeView(authViewModel: AuthViewModel())
}
