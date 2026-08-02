//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//
import Foundation

// MARK: - Steps (state machine states)
enum NewTripStep: Int, CaseIterable, Identifiable {
    case photos = 0
    case info = 1
    case location = 2
    case review = 3
    
    var id: Int { rawValue }
    
    func title(for language: AppLanguage) -> String {
        switch self {
        case .photos: return AppStrings.string(.newTripStepPhotos, language: language)
        case .info: return AppStrings.string(.newTripStepInfo, language: language)
        case .location: return AppStrings.string(.newTripStepLocation, language: language)
        case .review: return AppStrings.string(.newTripStepReview, language: language)
        }
    }
    
    func primaryButtonTitle(for language: AppLanguage) -> String {
        self == .review
        ? AppStrings.string(.commonSave, language: language)
        : AppStrings.string(.commonNext, language: language)
    }
    
    var isFirst: Bool { self == .photos }
    var isLast: Bool { self == .review }
    
    func next() -> NewTripStep? {
        NewTripStep(rawValue: rawValue + 1)
    }
    
    func previous() -> NewTripStep? {
        NewTripStep(rawValue: rawValue - 1)
    }
}
