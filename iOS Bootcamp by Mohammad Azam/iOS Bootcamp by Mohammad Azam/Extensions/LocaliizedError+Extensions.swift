//
//  LocaliizedError+Extensions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 04/12/26.
//

import Foundation

extension LocalizedError {
    var id: Int {
        localizedDescription.hashValue
    }
}
