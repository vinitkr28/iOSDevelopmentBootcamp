//
//  S44Genre.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 28/12/26.
//

import Foundation

enum Genre: Int, Codable, CaseIterable, Identifiable {
    
    case action = 1
    case horror
    case kids
    case friction
    case comedy
    
    var id: Int {
        rawValue
    }
    
    
}


extension Genre {
    
    var title: String {
        switch self {
        case .action:
            return "Action"
        case .horror:
            return "Horror"
        case .kids:
            return "Kids"
        case .friction:
            return "Friction"
        case .comedy:
            return "Comedy"
        }
    }
    
}
