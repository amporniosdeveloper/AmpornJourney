//
//  ProfileAvatarView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 24/7/2569 BE.
//

import SwiftUI
import UIKit

struct ProfileAvatarView: View {
    let data: Data?
    var size: CGFloat = 110
    var showsCameraBadge: Bool = false
    var onCameraTap: (() -> Void)? 
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            avatarImage
                .frame(width: size, height: size)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 3))
            if showsCameraBadge {
                Button {
                    onCameraTap?()
                } label: {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(AppTheme.Colors.textSecondary)
                        .frame(width: 32, height: 32)
                        .background(AppTheme.Colors.fieldBackground)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.1), radius: 2, y: 1)
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    @ViewBuilder
    private var avatarImage: some View {
        if let data, let image = UIImage(data: data) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
        } else {
            AppTheme.Colors.accent.opacity(0.25)
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: size * 0.4))
                        .foregroundStyle(AppTheme.Colors.accent)
                }
        }
    }
}
