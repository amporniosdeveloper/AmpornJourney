//
//  AppDateFormat.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 20/7/2569 BE.
//
import Foundation

enum AppDateFormat {
    
    static let dayMonthYear: DateFormatter = {
        let dateFormat = DateFormatter()
        dateFormat.locale = Locale(identifier: "en_US_POSIX")
        dateFormat.dateFormat = "d MMM yyyy" // 12 May 1987
        return dateFormat
    }()
    
    /// "Jan 2025" — Trips list, Diary group label แบบเดือนปี
    static let monthYear: DateFormatter = {
        let dateFormat = DateFormatter()
        dateFormat.locale = Locale(identifier: "en_US_POSIX") // รูปแบบคงที่ ไม่เพี้ยนตามภาษาเครื่องตอน MVP
        dateFormat.dateFormat = "MMM yyyy"
        return dateFormat
    }()

    /// ทีหลัง Detail / Edit อาจใช้แบบนี้
    static let mediumDate: DateFormatter = {
        let dateFormat = DateFormatter()
        dateFormat.locale = Locale(identifier: "en_US_POSIX")
        dateFormat.dateStyle = .medium
        dateFormat.timeStyle = .none
        return dateFormat
    }()

    static func monthYear(_ date: Date) -> String {
        monthYear.string(from: date)
    }
    
    static func dayMonthYear(_ date: Date) -> String {
        dayMonthYear.string(from: date)
    }
}
