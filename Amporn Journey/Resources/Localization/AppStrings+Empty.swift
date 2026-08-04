//
//  AppStrings+Empty.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 2/8/2569 BE.
//
import Foundation

private enum EmptyLanguage {
    static let pairs: [AppStrings.Key: (thai: String, english: String)] = [
        .emptyTripsTitle: ("ยังไม่มีทริป", "No Trips"),
        .emptyTripsSubtitle: ("เพิ่มทริปด้วยปุ่ม +", "Add a trip with the + button."),
        .emptyTripsFavorites: ("ยังไม่มีรายการโปรด", "No favorites yet."),
        .emptyTripsMapTitle: ("ยังไม่มีทริปบนแผนที่", "No Trips on Map"),
        .emptyTripsMapSubtitle: (
            "ลองล้างการค้นหาหรือตัวกรองรายการโปรด",
            "Try clearing search or favorites filter."
        ),
        .emptyDiaryTitle: ("ยังไม่มีรายการไดอารี่", "No Diary Entries"),
        .emptyDiarySubtitle: (
            "บันทึกทริปเพื่อให้เห็นในไทม์ไลน์ไดอารี่",
            "Save a trip to see it on your diary timeline."
        ),
        .emptyDiaryFavorites: ("ยังไม่มีทริปโปรด", "No favorite trips yet.")
    ]
}

extension AppStrings {
    static func emptyString(_ key: Key, language: AppLanguage) -> String? {
        guard let pair = EmptyLanguage.pairs[key] else { return nil }
        return language == .thai ? pair.thai : pair.english
    }
}
