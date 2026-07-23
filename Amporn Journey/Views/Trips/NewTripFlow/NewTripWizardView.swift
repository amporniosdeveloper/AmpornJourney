//
//  NewTripWizardView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 22/7/2569 BE.
//

import SwiftUI
import SwiftData

struct NewTripWizardView: View {
    @Bindable var tripsViewModel: TripsViewModel
    @State private var wizard = NewTripWizardViewModel()
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            VStack(spacing: AppTheme.Spacing.section) {
                
                // Progress ง่าย ๆ
                ProgressView(value: wizard.progress)
                    .tint(AppTheme.Colors.accent)
                    .padding(.horizontal)
                
                Text(wizard.currentStep.title)
                    .font(AppTheme.Typography.title)
                    .foregroundStyle(AppTheme.Colors.textPrimary)
                
                Text("Step \(wizard.currentStep.rawValue + 1) of 4")
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
                
                if let error = wizard.stepErrorMessage {
                    Text(error)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }
                
                stepContent
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                if wizard.currentStep != .location {
                    Spacer(minLength: 0)
                }
                
                HStack(spacing: 12) {
                    if !wizard.currentStep.isFirst {
                        Button("Back") { wizard.goBack() }
                            .font(AppTheme.Typography.button)
                            .frame(maxWidth: .infinity)
                            .frame(height: AppTheme.Spacing.buttonHeight)
                            .foregroundStyle(AppTheme.Colors.accent)
                            .overlay(
                                RoundedRectangle(cornerRadius: AppTheme.Radius.button)
                                    .stroke(AppTheme.Colors.accent, lineWidth: 1)
                            )
                    }
                    
                    PrimaryButton(
                        title: wizard.currentStep.primaryButtonTitle,
                        action: primaryAction,
                        isEnabled: wizard.currentStep == .review
                        ? wizard.canSave
                        : wizard.canGoNext
                    )
                }
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            }
            .padding(.top, 16)
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("New Trip")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        wizard.cancel()
                        dismiss()
                    }
                    .foregroundStyle(AppTheme.Colors.accent)
                }
            }
        }
    }
    
    @ViewBuilder
    private var stepContent: some View {
        switch wizard.currentStep {
        case .photos:
            NewTripPhotosStepView(wizard: wizard)
        case .info:
            NewTripInfoStepView(wizard: wizard)
                .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        case .location:
            NewTripLocationStepView(wizard: wizard)
                  .clipShape(RoundedRectangle(cornerRadius: 16))
                  .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        case .review:
            NewTripReviewStepView(wizard: wizard)
            .font(AppTheme.Typography.subtitle)
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
        }
    }
    
    private func primaryAction() {
        if wizard.currentStep == .review {
            do {
                _ = try wizard.commit(to: modelContext)
                tripsViewModel.reload(from: modelContext)
                wizard.reset()
                dismiss()
            } catch {
                wizard.presentCommitError(error)
            }
        } else {
            wizard.goNext()
        }
    }
}
