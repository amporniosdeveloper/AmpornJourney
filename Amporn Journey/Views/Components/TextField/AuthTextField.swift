//
//  AuthTextField.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 16/7/2569 BE.
//

import SwiftUI

struct AuthTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false          // true = SecureField (password)
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        Group {
            // Group ครอบ if/else เพราะ SwiftUI ต้องการ return type เดียวกัน
            if isSecure {
                SecureField("", text: $text, prompt: placeholderPrompt)
            } else {
                TextField("", text: $text, prompt: placeholderPrompt)
                    .keyboardType(keyboardType)
                    .textInputAutocapitalization(.never)  // email ไม่ auto-capitalize
                    .autocorrectionDisabled()               // ปิด autocorrect
            }
        }
        .font(AppTheme.Typography.body)
        .foregroundStyle(AppTheme.Colors.textPrimary)
        .padding(.horizontal, 16)                         // padding ภายใน field
        .frame(height: AppTheme.Spacing.buttonHeight)
        .background(AppTheme.Colors.fieldBackground)
        .overlay(
            // overlay วาดเส้นขอบทับ background (ไม่กินพื้นที่ layout)
            RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
    }

    // TextField prompt = placeholder สีเทา (iOS 15+)
    private var placeholderPrompt: Text {
        Text(placeholder)
            .foregroundStyle(AppTheme.Colors.placeholder)
    }
}
