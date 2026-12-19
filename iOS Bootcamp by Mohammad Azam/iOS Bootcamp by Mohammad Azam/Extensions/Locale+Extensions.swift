//
//  Locale+Extensions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 19/12/26.
//

import Foundation

extension Locale {
    static var currentCode: String {
        Locale.current.currency?.identifier ?? "INR"
    }
}
