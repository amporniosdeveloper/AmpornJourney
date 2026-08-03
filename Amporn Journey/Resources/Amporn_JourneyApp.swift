//
//  Amporn_JourneyApp.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import SwiftUI
import SwiftData
import FirebaseCore

@main
struct AmpornJourneyApp: App {
    let sharedModelContainer: ModelContainer
    
    init() {
        FirebaseApp.configure()
        // 💡 Defensive Architecture: การโหลดฐานข้อมูลจาก Disk มีความเสี่ยงที่จะเกิดข้อผิดพลาดได้ (เช่น พื้นที่เต็ม หรือไฟล์พัง)
        do {
            // 1. กำหนดรูปแบบ Storage Schema โดยระบุว่าคีย์เวิร์ดกลุ่มข้อมูลของเรามี 3 โมเดลนี้
            let schema = Schema([
                User.self,
                Trip.self,
                DiaryEntry.self,
            ])
            
            // 2. ตั้งค่า Configuration (ในอนาคตถ้าจะทำ CloudKit Sync เราจะมาเปิดใช้ตรงนี้ได้)
            let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            
            // 3. ทำการสร้าง Container ส่วนกลางขึ้นมาจริง ๆ และเก็บไว้ในตัวแปรหลัก
            self.sharedModelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
        } catch {
            fatalError("Could not initialize SwiftData ModelContainer: \(error.localizedDescription)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            AppLaunchView()
                .modelContainer(sharedModelContainer)
        }
    }
}
