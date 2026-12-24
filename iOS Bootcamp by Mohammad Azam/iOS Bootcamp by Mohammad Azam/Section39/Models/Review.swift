//
//  Review.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import Foundation
import SwiftData


@Model
final class Review {
    var subject: String
    var body: String
    var movie: Section39Movie?
    
    init(subject: String, body: String) {
        self.subject = subject
        self.body = body
    }
}
