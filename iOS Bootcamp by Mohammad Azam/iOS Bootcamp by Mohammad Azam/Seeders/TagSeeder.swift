//
//  TagSeeder.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 21/12/26.
//

import CoreData
import Foundation

class TagSeeder {
    private var context: NSManagedObjectContext

    static let commonTags = [
        "Food", "Dining", "Travel", "Entertainment", "Shopping",
        "Transportation", "Utilities", "Groceries", "Health", "Education",
    ]

    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func seed(_ commanTags: [String]) throws {
        for commanTag in commanTags {
            let tag = Tag(context: context)
            tag.name = commanTag

//            do {
                try context.save()
//            } catch {
//                print(error)
//            }

        }
    }
    
    
    
    
    
    
    /*

    func seed(_ commanTags: [String]) {
        for commanTag in commanTags {
            let tag = Tag(context: context)
            tag.name = commanTag

            do {
                try context.save()
            } catch {
                print(error)
            }

        }
    }
     */
}
