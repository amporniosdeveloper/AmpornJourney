//
//  TermsCheckbox.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//
import SwiftUI

struct TermsCheckbox: View {
    // Binding = ติ๊กแล้วค่าไปที่ ViewModel ทันที
    @Binding var isAgreed: Bool
    // แยก action ออกจาก UI — ทีหลังเปิด Safari / in-app WebView ได้
    var onTermsTapped: () -> Void = {}

    var body: some View {
        HStack(alignment: .center, spacing: 6) {
            // ปุ่ม checkbox — ไม่ใช้ Toggle เพราะ design เป็นกล่องติ๊ก ไม่ใช่สวิตช์
            Button {
                isAgreed.toggle()
            } label: {
                Image(systemName: isAgreed ? "checkmark.square.fill" : "square")
                    .font(.system(size: 22))
                    .foregroundStyle(
                        isAgreed
                            ? AppTheme.Colors.accent
                            : AppTheme.Colors.fieldBorder
                    )
            }
            .buttonStyle(.plain) // ไม่ให้มีเอฟเฟกต์ปุ่มระบบ
            // ข้อความ + ลิงก์สี accent ตาม design
            // Text + Button ผสมใน flow เดียวกันด้วย + และ Attributed / หรือแยกเป็น Text+Button
            termsText
        }
    }

    private var termsText: some View {
        // ใช้ ViewThatFits / Wrap ด้วย Text + Button ในบรรทัดเดียว
        // วิธีที่อ่านง่ายและ production-friendly: Text + Button ติดกัน
        VStack(alignment: .leading, spacing: 0) {
            // บรรทัดเดียว: I agree to the [Terms] and [Privacy]
            HStack(alignment: .center, spacing: 2) {
                Text("I agree to the")
                    .font(AppTheme.Typography.link)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                Button("Terms Conditions and Privacy Policy") {
                    onTermsTapped()
                }
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.accent)
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    @Previewable @State var agreed = false
    TermsCheckbox(isAgreed: $agreed)
        .padding()
        .background(AppTheme.Colors.background)
}
