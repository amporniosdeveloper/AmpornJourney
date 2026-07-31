//
//  DiaryMonthSection.swift
//  Amporn Journey
//
//  Created by Amporn Sonthi on 23/7/2569 BE.
//
import Foundation

struct DiaryMonthSection: Identifiable, Hashable {
    let id: String
    let title: String
    let items: [TripListItem]
    let sortDate: Date
}
