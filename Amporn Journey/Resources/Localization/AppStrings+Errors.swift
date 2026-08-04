//
//  AppStrings+Errors.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 2/8/2569 BE.
//
import Foundation

private enum ErrorLanguage {
    static let pairs: [AppStrings.Key: (thai: String, english: String)] = [
        .errorFillAllFields: ("กรุณากรอกข้อมูลให้ครบ", "Please fill in all fields."),
        .errorInvalidEmail: (
            "กรุณากรอกอีเมลให้ถูกต้อง",
            "Please enter a valid email address."
        ),
        .errorPasswordTooShort: (
            "รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร",
            "Password must be at least 6 characters."
        ),
        .errorPasswordsDoNotMatch: ("รหัสผ่านไม่ตรงกัน", "Passwords do not match."),
        .errorAgreeTerms: (
            "กรุณายอมรับข้อกำหนดและนโยบายความเป็นส่วนตัว",
            "Please agree to the Terms and Privacy Policy."
        ),
        .errorCouldNotStartSession: ("เริ่มเซสชันไม่สำเร็จ", "Could not start session."),
        .errorGooglePresent: (
            "ไม่สามารถเปิด Google Sign-In ได้",
            "Unable to present Google Sign-In."
        ),
        .errorInvalidEmailOrPassword: (
            "อีเมลหรือรหัสผ่านไม่ถูกต้อง",
            "Invalid email or password."
        ),
        .errorEmailAlreadyInUse: (
            "อีเมลนี้ถูกใช้แล้ว",
            "This email is already registered."
        ),
        .errorNetwork: (
            "เครือข่ายมีปัญหา กรุณาลองใหม่",
            "Network error. Please try again."
        ),
        .errorNoSignedInUser: ("ยังไม่ได้เข้าสู่ระบบ", "No signed-in user."),
        .errorUserNotFound: ("ไม่พบโปรไฟล์ผู้ใช้", "User profile not found."),
        .errorCompleteProfileFields: (
            "กรุณากรอกชื่อ อีเมล และวันเกิด",
            "Please enter name, email, and date of birth."
        ),
        .errorEditProfileFields: (
            "กรุณากรอกชื่อและอีเมลให้ถูกต้อง",
            "Please enter a valid name and email."
        ),
        .errorAddPhoto: (
            "กรุณาเพิ่มอย่างน้อย 1 รูป",
            "Please add at least one photo."
        ),
        .errorTitleCountry: (
            "กรุณากรอกชื่อทริปและประเทศ",
            "Please enter title and country."
        ),
        .errorSelectLocation: (
            "กรุณาเลือกตำแหน่งบนแผนที่",
            "Please select a location on the map."
        ),
        .errorLocationGeocodeFailed: (
            "ดึงชื่อสถานที่ไม่ได้ ใช้พิกัดแทน",
            "Could not fetch place name. Using coordinates."
        ),
        .errorLocationSearchFailed: (
            "ค้นหาสถานที่ไม่สำเร็จ กรุณาลองใหม่",
            "Location search failed. Please try again."
        ),
        .errorDraftIncomplete: ("ข้อมูลยังไม่ครบ", "Draft is incomplete."),
        .errorWrongStep: (
            "กรุณาทำทุกขั้นตอนก่อนบันทึก",
            "Please finish all steps before saving."
        ),
        .errorTripNotFound: ("ไม่พบทริป", "Trip not found."),
        .alertDiscardTitle: ("ทิ้งการแก้ไข?", "Discard changes?"),
        .alertDiscardMessage: (
            "มีการแก้ไขที่ยังไม่บันทึก ต้องการออกโดยไม่บันทึกหรือไม่?",
            "You have unsaved edits. Leave without saving?"
        ),
        .alertDeleteTripTitle: ("ลบทริปนี้?", "Delete this trip?")
    ]
}

extension AppStrings {
    static func errorString(_ key: Key, language: AppLanguage) -> String? {
        guard let pair = ErrorLanguage.pairs[key] else { return nil }
        return language == .thai ? pair.thai : pair.english
    }
}
