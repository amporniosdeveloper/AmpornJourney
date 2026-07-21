//
//  AppTheme.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

// MARK: - AppTheme
// enum แบบ namespace — ไม่ต้องสร้าง instance, เรียก AppTheme.Colors.background ได้เลย
enum AppTheme {

    // MARK: Colors
    enum Colors {
        // Color(red:green:blue:) รับค่า 0.0–1.0 (หาร 255 จาก hex)
        // #FAF9F6 → cream background ตาม design
        static let background = Color(red: 250/255, green: 249/255, blue: 246/255)

        // สี tab ไม่ active — ตรง design (เทาเข้ม ไม่ดำสนิท)
        static let tabInactive = Color(red: 110/255, green: 110/255, blue: 110/255)

        // #D96B77 → rose accent สำหรับปุ่มและลิงก์
        static let accent = Color(red: 217/255, green: 107/255, blue: 119/255)

        // สีข้อความหลัก — เกือบดำ อ่านง่ายบน cream
        static let textPrimary = Color(red: 51/255, green: 51/255, blue: 51/255)

        // ข้อความรอง เช่น subtitle
        static let textSecondary = Color(red: 120/255, green: 120/255, blue: 120/255)

        // placeholder ใน TextField
        static let placeholder = Color(red: 180/255, green: 180/255, blue: 180/255)

        // พื้นหลัง field / social button — ขาว
        static let fieldBackground = Color.white

        // เส้นขอบ field — เทาอ่อน
        static let fieldBorder = Color(red: 230/255, green: 230/255, blue: 230/255)
    }

    // MARK: Spacing
    enum Spacing {
        static let screenHorizontal: CGFloat = 24  // margin ซ้าย-ขวาทุกหน้า auth
        static let section: CGFloat = 24            // ระยะระหว่าง section
        static let field: CGFloat = 16              // ระยะระหว่าง TextField
        static let buttonHeight: CGFloat = 52       // ความสูงปุ่มมาตรฐาน
    }

    // MARK: Radius
    enum Radius {
        static let field: CGFloat = 14    // corner radius ของ TextField
        static let button: CGFloat = 14   // corner radius ของปุ่ม
    }

    // MARK: Typography
    enum Typography {
        // .rounded = ฟอนต์มน ตรง design
        static let title = Font.system(size: 28, weight: .bold, design: .rounded)
        static let subtitle = Font.system(size: 15, weight: .regular, design: .rounded)
        static let body = Font.system(size: 16, weight: .regular, design: .rounded)
        static let button = Font.system(size: 16, weight: .semibold, design: .rounded)
        static let link = Font.system(size: 14, weight: .medium, design: .rounded)
    }
}
