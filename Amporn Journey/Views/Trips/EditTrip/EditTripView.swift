//
//  EditTripView.swift
//  Amporn Journey
//
import SwiftUI
import SwiftData

struct EditTripView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Bindable var tripsViewModel: TripsViewModel
    @State private var editTripViewModel: EditTripViewModel
    @State private var showDiscardConfirm = false
    let sessionUserID: String?
    
    init(item: TripListItem, tripsViewModel: TripsViewModel, sessionUserID: String?) {
        self.tripsViewModel = tripsViewModel
        self.sessionUserID = sessionUserID
        _editTripViewModel = State(initialValue: EditTripViewModel(item: item))
    }
    
    var body: some View {
        @Bindable var bindableEditTrip = editTripViewModel
        ScrollView {
            VStack(spacing: AppTheme.Spacing.section) {
                if let message = editTripViewModel.errorMessage {
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.red)
                }
                EditTripPhotosStrip(photosData: $bindableEditTrip.draft.photosData)
                EditTripForm(
                    title: $bindableEditTrip.draft.title,
                    country: $bindableEditTrip.draft.country,
                    date: $bindableEditTrip.draft.date,
                    notes: $bindableEditTrip.draft.notes,
                    memories: $bindableEditTrip.draft.memories
                )
                PrimaryButton(
                    title: "Save Changes",
                    action: saveChanges,
                    isEnabled: editTripViewModel.canSave
                )
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.vertical, 20)
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
        .navigationTitle("Edit Trip")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    requestClose()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(AppTheme.Colors.textPrimary)
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    editTripViewModel.toggleFavorite()
                } label: {
                    Image(systemName: editTripViewModel.draft.isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(AppTheme.Colors.accent)
                }
            }
        }
        .confirmationDialog(
            "Discard changes?",
            isPresented: $showDiscardConfirm,
            titleVisibility: .visible
        ) {
            Button("Discard Changes", role: .destructive) {
                editTripViewModel.discardDraft()
                dismiss()
            }
            Button("Keep Editing", role: .cancel) { }
        } message: {
            Text("You have unsaved edits. Leave without saving?")
        }
    }
    
    private func saveChanges() {
        let tripRepository = TripRepository(context: modelContext)
        editTripViewModel.save(using: tripRepository)
        guard editTripViewModel.errorMessage == nil else { return }
        tripsViewModel.reload(from: modelContext, sessionUserID: sessionUserID)
        dismiss()
    }
    
    private func requestClose() {
        if editTripViewModel.hasUnsavedChanges {
            showDiscardConfirm = true
        } else {
            /// Back = ทิ้งของที่ยังไม่เซฟ (คืน baseline แล้วปิด)
            editTripViewModel.discardDraft()
            dismiss()
        }
    }
}

#Preview {
    NavigationStack {
        EditTripView(
            item: TripListItem.mocks[0],
            tripsViewModel: TripsViewModel(),
            sessionUserID: nil
        )
    }
}
