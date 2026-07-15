//
//  DataLayerTests.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 15/7/2569 BE.
//

import Testing
import SwiftData
import Foundation
@testable import Amporn_Journey

struct DataLayerTests {
    
    // 💡 Helper function เพื่อทำหน้าที่เป็น "Factory" ในการสร้าง Context จำลองบน RAM
    // แยกการทำงานออกมาให้ชัดเจน ปลอดภัย และนำกลับมาใช้ซ้ำ (Reusable) ได้ง่าย
    private func makeMockContent() throws -> ModelContext {
        let schema = Schema([User.self, Trip.self, DiaryEntry.self])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: schema, configurations: [configuration])
        return ModelContext(container)
    }
    
    @Test("Test Cascading Deletion: Removing a parent trip must automatically clear nested diary logs from volatile RAM.")
    func tripCascadingDeletion_shouldWipeLinkedDiaries() throws {
        
        let mockContext = try makeMockContext()
        
        let newTrip = Trip(
            title: "Singapore Comeback",
            country: "Singapore",
            date: Date(),
            latitude: 1.3521,
            longitude: 103.8198
        )
        let entry = DiaryEntry(content: "Preparing portfolio and eating chocolate cake!", trip: newTrip)
        
        mockContext.insert(newTrip)
        mockContext.insert(entry)
        try mockContext.save()
        
        mockContext.delete(newTrip)
        try mockContext.save()
        
        // THEN: คิวรีเรียกดูผลลัพธ์
//        4. THEN: ดึงข้อมูลไดอารี่ขึ้นมาตรวจสอบว่าโดนลบตามกฎ .cascade ไหม
                let descriptor = FetchDescriptor<DiaryEntry>()
                let remainingDiaries = try mockContext.fetch(descriptor)
        
        // 💡 Swift Testing Syntax: ใช้ #expect แทน XCTAssert แบบเก่า
                // เช็คว่าอาร์เรย์ต้องว่างเปล่า (isEmpty เป็น true)
                #expect(remainingDiaries.isEmpty == true, "Diaries database graph must be perfectly isolated and empty after parent deletion.")
            
    }
}
