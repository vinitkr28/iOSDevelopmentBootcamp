import Foundation
import SwiftData

@Model
final class S43Movie {
    var title: String
    var year: Int
    
    @Transient var reviewsCount: Int {
        reviews.count
    }
    
    @Transient var actorsCount: Int {
        actors.count
    }
    
    @Relationship(deleteRule: .cascade, inverse: \S43Review.movie)
    var reviews:[S43Review] = []
    
    @Relationship(deleteRule: .noAction, inverse: \S43Actor.movies)
    var actors:[S43Actor] = []
    
//    @Relationship(deleteRule: .nullify, inverse: \S43Actor.movies)
//    var actors:[S42Actor] = []
    

    init(title: String, year: Int) {
        self.title = title
        self.year = year
    }
}
