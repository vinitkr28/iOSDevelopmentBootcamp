//
//  S41Actor.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import Foundation
import SwiftData

@Model
final class S44Actor {
    var name: String
    
    var movies: [S44Movie] = []
    
    init(name: String) {
        self.name = name
    }
}
