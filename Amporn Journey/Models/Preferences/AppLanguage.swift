//
//  AppLanguage.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import Foundation

enum AppLanguage: String, CaseIterable, Identifiable, Codable {
    case thai
    case english

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .thai: return "ไทย (Thai)"
        case .english: return "English"
        }
    }
}
