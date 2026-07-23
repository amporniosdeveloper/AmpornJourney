//
//  NewTripReviewStepView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import SwiftUI
import UIKit

struct NewTripReviewStepView: View {
    @Bindable var wizard: NewTripWizardViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.section) {
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(Array(wizard.draft.photoData.enumerated()), id: \.offset) { _, data in
                            photoThumb(data)
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(wizard.draft.title)
                        .font(AppTheme.Typography.title)
                        .foregroundStyle(AppTheme.Colors.textPrimary)
                    
                    labelRow(icon: "mappin.and.ellipse", text: wizard.draft.country)
                    labelRow(icon: "calendar", text: AppDateFormat.monthYear(wizard.draft.date))
                    labelRow(icon: "location", text: wizard.draft.locationName)
                }
                
                reviewBlock(title: "Notes", body: wizard.draft.notes)
                reviewBlock(title: "Memories", body: wizard.draft.memories)
            }
            .padding(.horizontal, AppTheme.Spacing.screenHorizontal)
            .padding(.bottom, 16)
        }
    }
    
    private func photoThumb(_ data: Data) -> some View {
        Group {
            if let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                AppTheme.Colors.fieldBackground
            }
        }
        .frame(width: 72, height: 72)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
    private func labelRow(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
            Text(text)
        }
        .font(AppTheme.Typography.subtitle)
        .foregroundStyle(AppTheme.Colors.textSecondary)
    }
    
    private func reviewBlock(title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(AppTheme.Typography.button)
                .foregroundStyle(AppTheme.Colors.textPrimary)
            Text(body.isEmpty ? "—" : body)
                .font(AppTheme.Typography.body)
                .foregroundStyle(AppTheme.Colors.textPrimary)
        }
    }
}

#Preview {
    NewTripReviewStepView(wizard: NewTripWizardViewModel())
}
