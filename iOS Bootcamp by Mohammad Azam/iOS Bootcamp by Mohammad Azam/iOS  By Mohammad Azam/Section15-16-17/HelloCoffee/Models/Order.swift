//
//  Order.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 06/12/26.
//

import Foundation

enum CoffeeOrderError: Error {
    case invalidOrderId
}

enum CoffeeSize: String, Codable, CaseIterable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"
}

struct Order: Codable, Identifiable, Hashable {
    var id: Int?
    var name: String
    var coffeeName: String
    var total: Double
    var size: CoffeeSize
}

struct Device: Codable, Identifiable, Hashable {
    var id: String?
    var name: String
    var data: DeviceData?
}

struct DeviceData: Codable, Hashable {
    // The API returns a different `data` shape per device, so every key is optional
    var color: String?
    var capacity: String?
}
