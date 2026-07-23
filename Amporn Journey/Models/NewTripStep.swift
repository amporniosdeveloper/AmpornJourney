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

    var title: String {
        switch self {
        case .photos: return "Select Photos"
        case .info: return "Trip Info"
        case .location: return "Select Location"
        case .review: return "Review"
        }
    }

    /// ข้อความปุ่มล่างตาม design: Next / Save
    var primaryButtonTitle: String {
        self == .review ? "Save" : "Next"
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

