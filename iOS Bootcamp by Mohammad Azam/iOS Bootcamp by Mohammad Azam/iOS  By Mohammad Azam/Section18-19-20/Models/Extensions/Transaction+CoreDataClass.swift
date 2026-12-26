//
//  Transaction+CoreDataClass.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 10/12/26.
//

import Foundation
import CoreData

@objc(Transaction)
public class Transaction: NSManagedObject {
    
    public override func awakeFromInsert() {
        self.dateCreated = Date()
    }
    
}
