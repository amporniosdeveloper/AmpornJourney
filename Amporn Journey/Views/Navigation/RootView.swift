//
//  RootView.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 14/7/2569 BE.
//
import SwiftUI

struct RootView: View {
    @State private var authViewModel = AuthViewModel()

    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                VStack(spacing: 20) {
                    Text("Welcome to Amporn Journey! 🌏")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("You have successfully logged in.")
                        .foregroundStyle(.secondary)

                    Button("Log Out") {
                        authViewModel.logout()  // ใช้ logout() แทน set false ตรง ๆ
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                }
            } else {
                // ส่ง ViewModel ลงไป — ไม่ให้ LoginView สร้างของตัวเอง
                LoginView(authViewModel: authViewModel)
            }
        }
        .animation(.easeInOut, value: authViewModel.isAuthenticated)
    }
}
