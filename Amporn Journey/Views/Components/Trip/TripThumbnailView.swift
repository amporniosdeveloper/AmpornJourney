//
//  TripThumbnailView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 26/7/2569 BE.
//
import SwiftUI
import UIKit

struct TripThumbnailView: View {
    let photosData: [Data]
    var fallbackSystemName: String = "photo"
    var width: CGFloat = 72
    var height: CGFloat = 72
    var cornerRadius: CGFloat = 12
    var showsBorder: Bool = true
    
    var body: some View {
        Color.clear
            .frame(width: width, height: height)
            .overlay {
                thumbnailContent
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay {
                if showsBorder {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(AppTheme.Colors.fieldBorder, lineWidth: 1)
                }
            }
    }
    
    @ViewBuilder
    private var thumbnailContent: some View {
        if let photoData = photosData.first,
           let image = UIImage(data: photoData) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
        } else {
            AppTheme.Colors.fieldBackground
                .overlay {
                    Image(systemName: fallbackSystemName)
                        .font(.system(size: min(width, height) * 0.38))
                        .foregroundStyle(AppTheme.Colors.accent)
                }
        }
    }
}

#Preview("With placeholder") {
    TripThumbnailView(
        photosData: [],
        fallbackSystemName: "photo"
    )
    .padding()
    .background(AppTheme.Colors.background)
}

#Preview("Custom size (map-like)") {
    TripThumbnailView(
        photosData: [],
        fallbackSystemName: "photo",
        width: 72,
        height: 48,
        cornerRadius: 8
    )
    .padding()
    .background(AppTheme.Colors.background)
}
