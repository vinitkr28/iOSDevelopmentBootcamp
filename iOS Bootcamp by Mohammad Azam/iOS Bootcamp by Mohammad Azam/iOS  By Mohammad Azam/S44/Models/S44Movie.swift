//
//  Movie.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import Foundation
import SwiftData

@Model
final class S44Movie {
    var title: String
    var year: Int
    var genre: Genre
//    var genreId: Int
    
//    var genre: Genre {
//        Genre(rawValue: genreId)!
//    }
    
    @Transient var reviewsCount: Int {
        reviews.count
    }
    
    @Transient var actorsCount: Int {
        actors.count
    }
    
    @Relationship(deleteRule: .cascade, inverse: \S44Review.movie)
    var reviews:[S44Review] = []
    
    @Relationship(deleteRule: .noAction, inverse: \S44Actor.movies)
    var actors:[S44Actor] = []
    

    init(title: String, year: Int, genre: Genre) {
        self.title = title
        self.year = year
        self.genre = genre
//        self.genreId = genre.id
    }
}
