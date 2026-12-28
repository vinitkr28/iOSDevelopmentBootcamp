//
//  MoviesMigrationPlan.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 28/12/26.
//

import Foundation
import SwiftData

enum MoviesMigrationPlan: SchemaMigrationPlan {
    static var schemas: [any VersionedSchema.Type] {
        [MovieSchemaV1.self, MovieSchemaV2.self]
        //[MovieSchemaV1.self, MovieSchemaV2.self, MovieSchemaV3.self]
    }
    
    static var stages: [MigrationStage] {
        [migrateV1toV2]
        //[migrateV1toV2, migrateV2ToV3]
    }
    
    static let migrateV1toV2 = MigrationStage.custom(fromVersion: MovieSchemaV1.self, toVersion: MovieSchemaV2.self, willMigrate: { context in
        
        // Must use the V1 model type here: this context is backed by the V1 schema,
        // so fetching the V2 typealias would fail to cast.
        guard let movies = try? context.fetch(FetchDescriptor<MovieSchemaV1.S43Movie>()) else { return }
        
        var uniqueSet = Set<String>()
        
        /*
        for movie in movies {
            // Rename duplicates so the V2 unique constraint on title isn't violated
            if !uniqueSet.insert(movie.title).inserted {
                movie.title = movie.title + "\(UUID().uuidString)"
            }
        }
         */
        
        for movie in movies {
            // Rename duplicates so the V2 unique constraint on title isn't violated
            let originalTitle = movie.title
            var counter = 1
            
            // Append 1, 2, 3... until the title is unique
            while !uniqueSet.insert(movie.title).inserted {
                movie.title = "\(originalTitle)\(counter)"
                counter += 1
            }
        }
        
        try? context.save()
        
    }, didMigrate: nil)
    
    static let migrateV2ToV3 = MigrationStage.lightweight(fromVersion: MovieSchemaV2.self, toVersion: MovieSchemaV3.self)
    
}

/*
 
 
 
 static var schemas: [any VersionedSchema.Type] {
     [MovieSchemaV1.self, MovieSchemaV2.self, MovieSchemaV3.self]
 }
 
 
 
 
 
 static var stages: [MigrationStage] {
       [migrateV1toV2, migrateV2ToV3]
 }
 
 */
