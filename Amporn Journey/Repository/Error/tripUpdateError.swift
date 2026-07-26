//
//  NewTripSaveError.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import Foundation

enum tripUpdateError: LocalizedError {
    case incomplete
    case wrongStep
    case notFound
    
    var errorDescription: String? {
        switch self {
        case .incomplete:
            return "Draft is incomplete."
        case .wrongStep:
            return "Please finish all steps before saving."
        case .notFound:
            return "Trip not found."
        }
    }
}
