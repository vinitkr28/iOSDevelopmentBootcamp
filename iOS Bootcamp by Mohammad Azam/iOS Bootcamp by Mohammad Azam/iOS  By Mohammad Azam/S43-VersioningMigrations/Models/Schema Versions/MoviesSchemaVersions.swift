//
//  MoviesSchemaVersions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 28/12/26.
//

import Foundation
import SwiftData

enum MovieSchemaV1: VersionedSchema {
    
    static var versionIdentifier = Schema.Version(1, 0, 0) // Initial version
    
    static var models: [any PersistentModel.Type] {
        [S43Movie.self]
    }
    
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
        

        init(title: String, year: Int) {
            self.title = title
            self.year = year
        }
    }
    
}

enum MovieSchemaV2: VersionedSchema {
    
    static var versionIdentifier = Schema.Version(2, 0, 0) // Adding unique constraint to movie name
    
    static var models: [any PersistentModel.Type] {
        [S43Movie.self]
    }
    
    @Model
    final class S43Movie {
        
        @Attribute(.unique) var title: String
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
        

        init(title: String, year: Int) {
            self.title = title
            self.year = year
        }
    }
    
}

/*
 
 in all the places refactor the title with name and all the places where title is used in all the files.
 
 MovieSchemaV1
 var title: String
 
 MovieSchemaV2 keep the name with title
 @Attribute(.unique) var title: String
 
 
 go to the movie then use:
 typealias S43Movie = MovieSchemaV3.S43Movie
 
 next step is to change in MoviesMigrationPlan
 
 */


enum MovieSchemaV3: VersionedSchema {
    
    static var versionIdentifier = Schema.Version(3, 0, 0) // Changing title of movie to name property.
    
    static var models: [any PersistentModel.Type] {
        [S43Movie.self]
    }
    
    @Model
    final class S43Movie {
        
        @Attribute(.unique, originalName: "title") var name: String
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
        

        init(name: String, year: Int) {
            self.name = name
            self.year = year
        }
    }
    
}
