//
//  Budget_Extensions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import CoreData
import Foundation

extension Budget {

    static func exists(context: NSManagedObjectContext, title: String) -> Bool {
        let request = Budget.fetchRequest()
        request.predicate = NSPredicate(format: "title == %@", title)

        do {
            let results = try context.fetch(request)
            return !results.isEmpty
        } catch {
            return false
        }
    }
}
