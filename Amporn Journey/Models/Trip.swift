//
//  Trip.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 9/7/2569 BE.
//
import Foundation
import SwiftData

@Model
final class Trip {
    var title: String
    var country: String
    var date: Date
    var notes: String
    var memories: String
    var isFavorite: Bool
    var photoData: [Data]
    var latitude: Double
    var longitude: Double
    var user: User?
    
    /* ถ้าใช้ .cascade (แบบที่ออกแบบไว้ใน Document): เมื่อหนูสั่งลบ "ทริปไปเที่ยวสิงคโปร์" SwiftData จะรู้หน้าที่ทันทีว่า "อ๋อ ทริปนี้พังทลายแล้ว ไดอารี่ทุกวันที่ผูกอยู่ใต้ทริปนี้ต้องถูกลบเคลียร์ออกจาก Memory และ Disk ไปพร้อมกันด้วย" 💡 สรุปฝั่งเทคนิค: ข้อมูลในเอกสารออกแบบมา "ถูกแล้ว" แต่ตัวเลือกในโค้ดปัจจุบันยังปรับได้ดีกว่านี้ครับ ดังนั้น ทางเลือกที่ดีที่สุดคือเปลี่ยนโค้ดให้เป็น .cascade ครับ */
    @Relationship(deleteRule: .cascade, inverse: \DiaryEntry.trip)
    var diaryEntries: [DiaryEntry]?
    
    init(
        title: String,
        country: String,
        date: Date,
        notes: String = "",
        memories: String = "",
        isFavorite: Bool = false,
        photoData: [Data] = [],
        latitude: Double,
        longitude: Double,
        diaryEntries: [DiaryEntry] = []
    ){
        self.title = title
        self.country = country
        self.date = date
        self.notes = notes
        self.memories = memories
        self.isFavorite = isFavorite
        self.photoData = photoData
        self.latitude = latitude
        self.longitude = longitude
        self.diaryEntries = diaryEntries
    }
}
