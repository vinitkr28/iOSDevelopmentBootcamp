/*
 Created by Vinit Kumar on 25/12/26.
 
 SwiftData @Attribute(.unique)
 • SwiftData does an upsert. If you insert an S42Actor with a name that already exists, it updates the existing record instead of creating a duplicate or throwing an error.
 • The match is case-sensitive, so "Tom Hanks" and "tom hanks" count as different actors. If that matters, normalize the name before saving, for example name.lowercased().
 • Changing the unique constraint on a store that already has data can need a migration. During development, deleting the app from the simulator is usually enough.

 
 */


import Foundation
import SwiftData

@Model
final class S42Actor {
//    var name: String
    @Attribute(.unique) var name: String
    
    var movies: [S42Movie] = []
    
    init(name: String) {
        self.name = name
    }
}

/*
 
If you want to check before inserting, for example to show an error or reuse the existing actor, use a fetch with a predicate:

let name = "Tom Hanks"
var descriptor = FetchDescriptor<S42Actor>(
    predicate: #Predicate { $0.name == name }
)
descriptor.fetchLimit = 1

if let existing = try context.fetch(descriptor).first {
    // reuse `existing`
} else {
    context.insert(S42Actor(name: name))
}
*/
