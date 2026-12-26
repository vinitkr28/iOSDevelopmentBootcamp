import Foundation
import SwiftData

@Model
final class S43Actor {
//    var name: String
    @Attribute(.unique) var name: String
    
    var movies: [S43Movie] = []
    
    init(name: String) {
        self.name = name
    }
}
