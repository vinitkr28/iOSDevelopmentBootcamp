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
    
    @Relationship(deleteRule: .noAction, inverse: \S41Actor.movies)
    var actors:[S41Actor] = []
    
//    @Relationship(deleteRule: .nullify, inverse: \S41Actor.movies)
//    var actors:[S41Actor] = []
    

    init(title: String, year: Int) {
        self.title = title
        self.year = year
    }
}
