//
//  Untitled.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 30/7/2569 BE.
//
import Foundation

enum ProfileMode {
    case complete
    case edit

    func navigationTitle(for language: AppLanguage) -> String {
        switch self {
        case .complete: return AppStrings.string(.profileCompleteTitle, language: language)
        case .edit: return AppStrings.string(.profileEditTitle, language: language)
        }
    }
}
