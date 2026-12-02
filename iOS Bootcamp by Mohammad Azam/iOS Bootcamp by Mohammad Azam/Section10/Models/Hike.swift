//
//  Hike.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 19/11/26.
//

import Foundation

struct Hike: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let photo: String
    let miles: Double
}
