//
//  Untitled.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 22/12/26.
//

import Foundation
import CoreData

extension Expense {
    var total: Double {
        amount * Double(quantity)
    }
}
