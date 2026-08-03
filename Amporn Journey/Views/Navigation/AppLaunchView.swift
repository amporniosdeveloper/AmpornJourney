//
//  AppLaunchView.swift
//  Amporn Journey
//
import SwiftUI

struct AppLaunchView: View {
    @State private var showSplash = true

    var body: some View {
        Group {
            if showSplash {
                SplashView()
            } else {
                RootView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: showSplash)
        .task {
            try? await Task.sleep(for: .seconds(2))
            showSplash = false
        }
    }
}

#Preview {
    AppLaunchView()
}
