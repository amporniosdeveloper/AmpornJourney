//
//  DiaryTimelineView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//

import SwiftUI

struct DiaryTimelineView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                Text("Diary")
                    .font(AppTheme.Typography.title)
                Text("Task 5.1 will add the timeline here.")
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("Diary")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    DiaryTimelineView()
}
