//
//  SplashView.swift
//  Amporn Journey
//
import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color(red: 0.93, green: 0.95, blue: 0.92)
                .ignoresSafeArea()

            Image("SplashIllustration")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .accessibilityLabel("Amporn Journey")
    }
}

#Preview {
    SplashView()
}
