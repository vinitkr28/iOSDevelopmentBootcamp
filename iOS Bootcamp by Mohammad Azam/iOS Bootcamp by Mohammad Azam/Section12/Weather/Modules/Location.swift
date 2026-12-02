//
//  Location.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 23/11/26.
//



import Foundation

struct Location: Decodable {
    let name: String
    let lat: Double
    let lon: Double
    let country: String
    let state: String
}
