//
//  AppStrings+TabsTrips.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 2/8/2569 BE.
//
import Foundation

private enum MainUILanguage {
    static let pairs: [AppStrings.Key: (thai: String, english: String)] = [
        .tabTrips: ("ทริป", "Trips"),
        .tabDiary: ("ไดอารี่", "Diary"),
        .tabProfile: ("โปรไฟล์", "Profile"),
        .tabSettings: ("ตั้งค่า", "Setting"),

        .tripsTitle: ("ทริป", "Trips"),
        .tripsMapTitle: ("แผนที่", "Map"),
        .tripsList: ("รายการ", "List"),
        .tripsMap: ("แผนที่", "Map"),
        .tripsSearchPlaceholder: ("ค้นหาทริป", "Search trips"),
        .tripsNewTrip: ("ทริปใหม่", "New Trip"),
        .tripsFavorites: ("ตัวกรองรายการโปรด", "Favorites filter"),

        .tripNotes: ("โน้ต", "Notes"),
        .tripMemories: ("ความทรงจำ", "Memories"),
        .tripPhotos: ("รูปภาพ", "Photos"),
        .tripEdit: ("แก้ไขทริป", "Edit Trip"),
        .tripDelete: ("ลบทริป", "Delete Trip"),
        .tripBack: ("ย้อนกลับ", "Back"),

        .commonCancel: ("ยกเลิก", "Cancel"),
        .commonSave: ("บันทึก", "Save"),
        .commonNext: ("ถัดไป", "Next"),
        .commonBack: ("ย้อนกลับ", "Back"),
        .commonDiscard: ("ทิ้งการแก้ไข", "Discard Changes"),
        .commonKeepEditing: ("แก้ไขต่อ", "Keep Editing"),
        .commonMore: ("เพิ่มเติม", "More"),

        .newTripTitle: ("ทริปใหม่", "New Trip"),
        .newTripStepPhotos: ("เลือกภาพ", "Select Photos"),
        .newTripStepInfo: ("ข้อมูลทริป", "Trip Info"),
        .newTripStepLocation: ("เลือกสถานที่", "Select Location"),
        .newTripStepReview: ("ตรวจสอบ", "Review"),
        .newTripStepOf: ("ขั้นตอน %d จาก %d", "Step %d of %d"),
        .newTripAddPhotos: ("เพิ่มรูปภาพ", "Add Photos"),
        .newTripAddMore: ("เพิ่มอีก", "Add more"),
        .newTripLocationSearchPlaceholder: (
            "ค้นหาประเทศหรือสถานที่",
            "Search country or place"
        ),
        .newTripLocationTapHint: ("แตะแผนที่เพื่อปักหมุด", "Tap the map to drop a pin"),
        .newTripLocationFinding: ("กำลังค้นหาชื่อสถานที่...", "Finding place name..."),
        .newTripLocationNoResults: ("ไม่พบผลลัพธ์", "No results found"),

        .editTripTitle: ("แก้ไขทริป", "Edit Trip"),
        .editTripSave: ("บันทึกการแก้ไข", "Save Changes"),

        .diaryTitle: ("ไดอารี่", "Diary"),
        .diaryFilterAll: ("ทั้งหมด", "All"),
        .diaryFilterFavorites: ("รายการโปรด", "Favorites"),

        .profileTitle: ("โปรไฟล์", "Profile"),
        .profileEmail: ("อีเมล", "Email"),
        .profileMemberSince: ("สมาชิกตั้งแต่", "Member Since"),
        .profileDateOfBirth: ("วันเกิด", "Date of Birth"),
        .profileBio: ("เกี่ยวกับฉัน", "Bio"),
        .profileEditA11y: ("แก้ไขโปรไฟล์", "Edit Profile"),
        .profileCompleteTitle: ("กรอกโปรไฟล์ให้ครบ", "Complete Profile"),
        .profileEditTitle: ("แก้ไขโปรไฟล์", "Edit Profile"),
        .profileSave: ("บันทึก", "Save"),
        .profileSaveContinue: ("บันทึกแล้วไปต่อ", "Save & Continue"),
        .profileDone: ("เสร็จสิ้น", "Done"),
        .profileLogOut: ("ออกจากระบบ", "Log out")
    ]
}

extension AppStrings {
    static func mainUIString(_ key: Key, language: AppLanguage) -> String? {
        guard let pair = MainUILanguage.pairs[key] else { return nil }
        return language == .thai ? pair.thai : pair.english
    }
}
