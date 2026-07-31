//
//  AuthTextField.swift
//  Amporn Journey
//
import SwiftUI

struct AuthTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default

    @State private var isPasswordVisible = false

    var body: some View {
        HStack(spacing: 8) {
            Group {
                if isSecure && !isPasswordVisible {
                    SecureField("", text: $text, prompt: placeholderPrompt)
                } else {
                    TextField("", text: $text, prompt: placeholderPrompt)
                        .keyboardType(isSecure ? .default : keyboardType)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
            }

            if isSecure {
                Button {
                    isPasswordVisible.toggle()
                } label: {
                    Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isPasswordVisible ? "Hide password" : "Show password")
            }
        }
        .font(AppTheme.Typography.body)
        .foregroundStyle(AppTheme.Colors.textPrimary)
        .padding(.horizontal, 16)
        .frame(height: AppTheme.Spacing.buttonHeight)
        .background(AppTheme.Colors.fieldBackground)
        .overlay(
            RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
    }

    private var placeholderPrompt: Text {
        Text(placeholder)
            .foregroundStyle(AppTheme.Colors.placeholder)
    }
}
