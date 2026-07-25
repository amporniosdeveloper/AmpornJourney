//
//  ThemeOptionCard.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//
import SwiftUI

struct ThemeOptionCard: View {
    let id: AppThemeID
    let isSelected: Bool
    var onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(ThemeCatalog.palette(for: id).accent.opacity(0.25))
                    .frame(width: 56, height: 72)
                    .overlay {
                        Image(systemName: previewSymbol)
                            .foregroundStyle(ThemeCatalog.palette(for: id).accent)
                    }

                Text(id.displayName)
                    .font(AppTheme.Typography.button)
                    .foregroundStyle(AppTheme.Colors.textPrimary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(AppTheme.Colors.accent)
                }
            }
            .padding(10)
            .background(AppTheme.Colors.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isSelected ? AppTheme.Colors.accent : AppTheme.Colors.fieldBorder,
                        lineWidth: isSelected ? 2 : 1
                    )
            )
        }
        .buttonStyle(.plain)
    }

    private var previewSymbol: String {
        switch id {
        case .vintage: return "leaf.fill"
        case .pastel: return "circle.hexagongrid.fill"
        case .travelDiary: return "cloud.sun.fill"
        }
    }
}
