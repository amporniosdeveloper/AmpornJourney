//
//  ProfileView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                Text("Profile")
                    .font(AppTheme.Typography.title)
                Text("Task 5.2 will add profile + edit here.")
                    .font(AppTheme.Typography.subtitle)
                    .foregroundStyle(AppTheme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppTheme.Colors.background.ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ProfileView()
}
