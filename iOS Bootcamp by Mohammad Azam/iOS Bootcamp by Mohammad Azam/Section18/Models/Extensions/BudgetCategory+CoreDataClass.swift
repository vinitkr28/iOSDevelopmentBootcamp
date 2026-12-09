//
//  BudgetCategory+CoreDataClass.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 09/12/26.
//

import Foundation
import CoreData

@objc(BudgetCategory)
public class BudgetCategory: NSManagedObject {
    
    public override func awakeFromInsert() {
        self.dateCreated = Date()
    }
}
