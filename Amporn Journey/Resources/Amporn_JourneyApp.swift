//
//  Amporn_JourneyApp.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import SwiftUI
import SwiftData

@main
struct AmpornJourneyApp: App {
    // 💡 Senior Logic: เราประกาศ ModelContainer เป็น property ตัวแปรภายใน class/struct
    // เพื่อให้เราสามารถเข้าควบคุมจังหวะการทำ Initialization (Runtime Configuration) ได้ดีกว่าการแปะ Macro โดด ๆ
    let sharedModelContainer: ModelContainer
    
    init() {
        // 💡 Defensive Architecture: การโหลดฐานข้อมูลจาก Disk มีความเสี่ยงที่จะเกิดข้อผิดพลาดได้ (เช่น พื้นที่เต็ม หรือไฟล์พัง)
        // Senior Dev จะใช้ do-catch ครอบไว้เสมอเพื่อป้องกันแอป Crash ตั้งแต่วินาทีแรกที่ผู้ใช้งานเปิดแอป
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
            // 💡 Interview Rationale: ในห้องสัมภาษณ์ ฝรั่งจะชอบถามว่าถ้าโหลด Database ไม่ผ่านคุณทำอย่างไร
            // สำหรับพอร์ตใบนี้ เราใช้ fatalError เพื่อบอกให้นักพัฒนาทราบทันทีระหว่างเทส
            // แต่บนแอป Production จริง เราจะเปลี่ยนท่อนนี้ให้สลับไปโชว์ UI หน้าต่างกู้คืนระบบ (Fallback Error UI)
            fatalError("Could not initialize SwiftData ModelContainer: \(error.localizedDescription)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            // 💡 Context Injection: ทำการฉีด Container เข้าสู่ระบบหน้าต่างแอปส่วนกลาง
            // เลเยอร์มุมมอง (Views) ทุกหน้าหลังจากนี้จะสามารถเรียกใช้งานฐานข้อมูลผ่านคำสั่ง @Environment(\.modelContext) ได้ทันที
            RootView()
                .modelContainer(sharedModelContainer)
        }
    }
}
