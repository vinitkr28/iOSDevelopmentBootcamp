//
//  S41Actor.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import Foundation
import SwiftData

@Model
final class S41Actor {
    var name: String
    
    var movies: [S41Movie] = []
    
    init(name: String) {
        self.name = name
    }
}
