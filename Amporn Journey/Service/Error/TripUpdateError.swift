//
//  NewTripSaveError.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import Foundation

enum TripUpdateError: LocalizedError {
    case incomplete
    case wrongStep
    case notFound
    
    var errorDescription: String? {
        let language = ThemeStore.shared.selectedLanguage
        switch self {
        case .incomplete:
            return AppStrings.string(.errorDraftIncomplete, language: language)
        case .wrongStep:
            return AppStrings.string(.errorWrongStep, language: language)
        case .notFound:
            return AppStrings.string(.errorTripNotFound, language: language)
        }
    }
}
