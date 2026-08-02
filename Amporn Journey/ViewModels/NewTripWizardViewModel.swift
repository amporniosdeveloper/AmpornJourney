//
//  NewTripWizardViewModel.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//
import Foundation
import CoreLocation
import Observation
import SwiftData

@Observable
final class NewTripWizardViewModel {
    // MARK: - State
    var currentStep: NewTripStep = .photos
    var draft = NewTripDraft()
    var stepErrorMessage: String?
    var didFinishSave = false
    
    // MARK: - Progress (สำหรับ UI progress ทีหลัง)
    var progress: Double {
        Double(currentStep.rawValue + 1) / Double(NewTripStep.allCases.count)
    }
    
    // MARK: - Per-step validation
    var canGoNext: Bool {
        switch currentStep {
        case .photos:
            return !draft.photoData.isEmpty
        case .info:
            return !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !draft.country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        case .location:
            return draft.hasLocation
        case .review:
            return canSave
        }
    }
    
    var canSave: Bool {
        !draft.photoData.isEmpty
        && !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && !draft.country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && draft.hasLocation
    }
    
    // MARK: - Navigation actions
    func goNext() {
        stepErrorMessage = nil
        guard canGoNext else {
            stepErrorMessage = validationMessage(for: currentStep)
            return
        }
        guard let next = currentStep.next() else { return }
        currentStep = next
    }
    
    func goBack() {
        stepErrorMessage = nil
        guard let previous = currentStep.previous() else { return }
        currentStep = previous
    }
    
    /// Cancel ทั้ง flow — ทิ้ง draft
    func cancel() {
        reset()
    }
    
    func reset() {
        currentStep = .photos
        draft = NewTripDraft()
        stepErrorMessage = nil
        didFinishSave = false
    }
    
    func addPhotoData(_ data: Data) {
        var updated = draft
        updated.photoData.append(data)
        draft = updated          // ← assign ทั้งก้อน ให้ Observable รู้
        stepErrorMessage = nil
    }
    
    func removePhotoData(at index: Int) {
        guard draft.photoData.indices.contains(index) else { return }
        var updated = draft
        updated.photoData.remove(at: index)
        draft = updated
    }
    
    func addPhotoDataList(_ items: [Data]) {
        var updated = draft
        updated.photoData.append(contentsOf: items)
        draft = updated
        stepErrorMessage = nil
    }
    
    func setLocation(latitude: Double, longitude: Double, name: String) {
        var updated = draft
        updated.latitude = latitude
        updated.longitude = longitude
        updated.locationName = name
        draft = updated
        stepErrorMessage = nil
    }
    
    func clearLocation() {
        var updated = draft
        updated.latitude = nil
        updated.longitude = nil
        updated.locationName = ""
        draft = updated
    }
    
    /// Orchestrator: validate step → map draft → persist → list item
    @discardableResult
    func commit(to context: ModelContext, sessionUserID: String) throws -> TripListItem {
        stepErrorMessage = nil
        guard currentStep == .review else {
            throw TripUpdateError.wrongStep
        }
        guard canSave else {
            throw TripUpdateError.incomplete
        }

        let userRepository = UserRepository(context: context)
        guard let user = try userRepository.fetchBySessionID(sessionUserID) else {
            throw TripUpdateError.incomplete // หรือ error ใหม่ later
        }

        let trip = try draft.makeTrip()
        let repository = TripRepository(context: context)
        try repository.save(trip, for: user)
        didFinishSave = true
        return trip.toListItem()
    }
    
    /// สำหรับโชว์ข้อความบน UI
    func presentCommitError(_ error: Error) {
        stepErrorMessage = error.localizedDescription
    }

    // MARK: - Messages
    private func validationMessage(for step: NewTripStep) -> String {
        switch step {
        case .photos:
            return ThemeStore.shared.text(.errorAddPhoto)
        case .info:
            return ThemeStore.shared.text(.errorTitleCountry)
        case .location:
            return ThemeStore.shared.text(.errorSelectLocation)
        case .review:
            return ThemeStore.shared.text(.errorDraftIncomplete)
        }
    }
}
