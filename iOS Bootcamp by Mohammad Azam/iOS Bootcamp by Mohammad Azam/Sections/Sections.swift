//
//  Sections.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.
//

import Foundation

struct Section: Identifiable, Hashable{
    let id: Int
    let title: String
    let name: String
    let description: String
    var subSections: [String] = []
}
