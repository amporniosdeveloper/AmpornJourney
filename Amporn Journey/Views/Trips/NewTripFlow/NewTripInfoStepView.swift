//
//  NewTripInfoStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
//
import SwiftUI

struct NewTripInfoStepView: View {
    @Bindable var wizard: NewTripWizardViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.field) {

                FormTextField(
                    placeholder: "Title",
                    text: titleBinding
                )

                FormTextField(
                    placeholder: "Country",
                    text: countryBinding
                )

                // design ไอคอนปฏิทิน
                DatePicker(
                    "",
                    selection: dateBinding,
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

                FormTextEditor(
                    placeholder: "Notes",
                    text: notesBinding,
                    minHeight: 110
                )

                FormTextEditor(
                    placeholder: "Memories",
                    text: memoriesBinding,
                    minHeight: 110
                )
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.bottom, 16)
        }
    }

    // MARK: - Bindings
    // draft เป็น struct ใน @Observable — set แล้ว assign ทั้งก้อนให้ UI รีเฟรชชัวร์
    private var titleBinding: Binding<String> {
        Binding(
            get: { wizard.draft.title },
            set: { newValue in
                var updated = wizard.draft
                updated.title = newValue
                wizard.draft = updated
            }
        )
    }

    private var countryBinding: Binding<String> {
        Binding(
            get: { wizard.draft.country },
            set: { newValue in
                var updated = wizard.draft
                updated.country = newValue
                wizard.draft = updated
            }
        )
    }

    private var dateBinding: Binding<Date> {
        Binding(
            get: { wizard.draft.date },
            set: { newValue in
                var updated = wizard.draft
                updated.date = newValue
                wizard.draft = updated
            }
        )
    }

    private var notesBinding: Binding<String> {
        Binding(
            get: { wizard.draft.notes },
            set: { newValue in
                var updated = wizard.draft
                updated.notes = newValue
                wizard.draft = updated
            }
        )
    }

    private var memoriesBinding: Binding<String> {
        Binding(
            get: { wizard.draft.memories },
            set: { newValue in
                var updated = wizard.draft
                updated.memories = newValue
                wizard.draft = updated
            }
        )
    }
}

#Preview {
    NewTripInfoStepView(wizard: NewTripWizardViewModel())
        .background(AppTheme.Colors.background)
}
