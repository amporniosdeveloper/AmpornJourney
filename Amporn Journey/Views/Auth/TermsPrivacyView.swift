//
//  TermsPrivacyView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 27/7/2569 BE.
//
import SwiftUI

struct TermsPrivacyView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var themeStore = ThemeStore.shared

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.top, 28)
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)

            ScrollView {
                Text(TermsPrivacyCopy.body)
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .lineSpacing(4)
                    .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                    .padding(.top, AppTheme.Spacing.section)
                    .padding(.bottom, 24)
            }

            PrimaryButton(title: "Close") { dismiss() }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
                .padding(.top, 8)
                .padding(.bottom, 16)
        }
        .background(AppTheme.Colors.background.ignoresSafeArea())
    }

    private var header: some View {
        HStack {
            Spacer(minLength: 0)
            Text("Terms & Privacy")
                .font(AppTheme.Typography.body.weight(.semibold))
                .foregroundStyle(AppTheme.Colors.textPrimary)
            Spacer(minLength: 0)
        }
        .overlay(alignment: .trailing) {
            Button("Close") { dismiss() }
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.accent)
        }
    }
}

// MARK: - Placeholder copy (Mock Up UI content only — not domain logic)
// Mockup text for UI fill — SwiftLint line_length may warn; ignore for this placeholder.
private enum TermsPrivacyCopy {
    static let body = """
    By creating an account, you agree to use Amporn Journey responsibly \
    and only for personal travel journaling. Please do not use the app \
    to harm others, spam accounts, or upload content that violates local laws.

    Amporn Journey helps you save trips, photos, notes, memories, and \
    profile details so you can revisit your journeys later. Features such \
    as trip lists, maps, diary timeline, and profile editing are part of \
    this learning MVP and may change as the project grows.

    For this MVP, your data is stored locally on this device. That means \
    trip photos, diary-related notes, and profile information stay on your \
    phone unless you later add cloud sync, backup, or account recovery.

    Please avoid uploading content you do not own or do not have permission \
    to share. Keep personal information accurate so your profile and trip \
    records remain useful. You are responsible for the notes and images \
    you choose to save in the app.

    You can review, update, or delete your information later from Profile \
    and Settings. If you sign out, you can sign back in to continue using \
    the app with the current mock auth flow used for practice and demos.

    We may improve privacy controls, theme options, and data handling in \
    future updates. Until then, treat this screen as sample product copy \
    that explains the spirit of Terms and Privacy for Amporn Journey.

    This Terms & Privacy text is a learning-project placeholder for UI \
    practice. It is not final legal advice. Official Terms of Service and \
    Privacy Policy will replace this content in a future update.
    """
}

#Preview {
    TermsPrivacyView()
}
