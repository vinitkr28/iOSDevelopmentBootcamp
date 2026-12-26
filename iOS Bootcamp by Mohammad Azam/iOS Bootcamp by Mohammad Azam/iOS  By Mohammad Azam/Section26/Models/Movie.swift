//
//  ee.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//
// In the Identifier and Type -> Target Membership => include iOS Bootcamp by Mohammad Azam E2EUITests

import Foundation

struct MovieResponse: Decodable {
    let Search: [Movie]
}

struct Movie: Identifiable,Decodable {
    var id: String {
        imdbID
    }
    
    let title: String
    let year: String
    let imdbID: String
    let type: String
    let poster: URL?

    private enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imdbID = "imdbID"
        case type = "Type"
        case poster = "Poster"
    }
}
