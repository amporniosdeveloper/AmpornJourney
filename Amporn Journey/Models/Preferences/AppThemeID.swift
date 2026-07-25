//
//  AppThemeID.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import Foundation

enum AppThemeID: String, CaseIterable, Identifiable, Codable {
    case vintage
    case pastel
    case travelDiary

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .vintage: return "Vintage"
        case .pastel: return "Pastel"
        case .travelDiary: return "Travel Diary"
        }
    }
}
