//
//  EditTripViewModel.swift
//  Amporn Journey
//

import Foundation
import Observation

@Observable
final class EditTripViewModel {
    var draft: EditTripDraft
    var errorMessage: String?
    private let baselineDraft: EditTripDraft

    init(item: TripListItem) {
        let initialDraft = EditTripDraft(from: item)
        draft = initialDraft
        baselineDraft = initialDraft
    }

    var canSave: Bool {
        !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !draft.country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var hasUnsavedChanges: Bool {
        draft != baselineDraft
    }

    func toggleFavorite() {
        draft.isFavorite.toggle()
    }

    func discardDraft() {
        draft = baselineDraft
        errorMessage = nil
    }

    func save(using tripRepository: TripRepository) {
        errorMessage = nil
        guard canSave else {
            errorMessage = ThemeStore.shared.text(.errorTitleCountry)
            return
        }
        do {
            try tripRepository.update(id: draft.id, with: draft)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
