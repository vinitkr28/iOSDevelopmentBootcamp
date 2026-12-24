//
//  Movie.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import Foundation
import SwiftData

@Model
final class S41Movie {
    var title: String
    var year: Int
    
    @Relationship(deleteRule: .cascade, inverse: \S41Review.movie)
    var reviews:[S41Review] = []
    

    init(title: String, year: Int) {
        self.title = title
        self.year = year
    }
}
