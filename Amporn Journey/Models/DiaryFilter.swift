//
//  DiaryFilter.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//

import Foundation

enum DiaryFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case favorites = "Favorites"

    var id: String { rawValue }
}
