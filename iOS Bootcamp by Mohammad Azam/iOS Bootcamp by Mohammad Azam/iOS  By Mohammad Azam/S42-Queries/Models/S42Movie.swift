//
//  Movie.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import Foundation
import SwiftData

@Model
final class S42Movie {
    var title: String
    var year: Int
    
    @Transient var reviewsCount: Int {
        reviews.count
    }
    
    @Transient var actorsCount: Int {
        actors.count
    }
    
    @Relationship(deleteRule: .cascade, inverse: \S42Review.movie)
    var reviews:[S42Review] = []
    
    @Relationship(deleteRule: .noAction, inverse: \S42Actor.movies)
    var actors:[S42Actor] = []
    
//    @Relationship(deleteRule: .nullify, inverse: \S42Actor.movies)
//    var actors:[S42Actor] = []
    

    init(title: String, year: Int) {
        self.title = title
        self.year = year
    }
}
