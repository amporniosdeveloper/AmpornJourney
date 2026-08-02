//
//  DiaryFilter.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import Foundation

enum DiaryFilter: String, CaseIterable, Identifiable {
    case all
    case favorites
    var id: String { rawValue }

    func title(for language: AppLanguage) -> String {
        switch self {
        case .all: return AppStrings.string(.diaryFilterAll, language: language)
        case .favorites: return AppStrings.string(.diaryFilterFavorites, language: language)
        }
    }
}
