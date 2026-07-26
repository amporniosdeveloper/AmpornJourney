//
//  EditTripForm.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 25/7/2569 BE.
////
//  EditTripForm.swift
//  Amporn Journey
//

import SwiftUI

struct EditTripForm: View {
    @Binding var title: String
    @Binding var country: String
    @Binding var date: Date
    @Binding var notes: String
    @Binding var memories: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.field) {
            labeledField(title: "Title") {
                FormTextField(placeholder: "Title", text: $title)
            }

            labeledField(title: "Country") {
                FormTextField(
                    placeholder: "Country",
                    text: $country,
                    trailingSystemImage: "chevron.right"
                )
            }

            labeledField(title: "Date") {
                DatePicker(
                    "",
                    selection: $date,
                    displayedComponents: [.date]
                )
                .labelsHidden()
                .datePickerStyle(.compact)
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: AppTheme.Spacing.buttonHeight)
                .background(AppTheme.Colors.fieldBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.field)
                        .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.field))
                .overlay(alignment: .trailing) {
                    Image(systemName: "calendar")
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                        .padding(.trailing, 16)
                        .allowsHitTesting(false)
                }
            }

            labeledField(title: "Notes") {
                FormTextEditor(placeholder: "Notes", text: $notes, minHeight: 110)
            }

            labeledField(title: "Memories") {
                FormTextEditor(placeholder: "Memories", text: $memories, minHeight: 110)
            }
        }
    }

    private func labeledField<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTheme.Typography.link)
                .foregroundStyle(AppTheme.Colors.textSecondary)
            content()
        }
    }
}
