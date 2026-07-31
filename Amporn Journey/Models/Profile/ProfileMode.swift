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

    var navigationTitle: String {
        switch self {
        case .complete: return "Complete Profile"
        case .edit: return "Edit Profile"
        }
    }
}
