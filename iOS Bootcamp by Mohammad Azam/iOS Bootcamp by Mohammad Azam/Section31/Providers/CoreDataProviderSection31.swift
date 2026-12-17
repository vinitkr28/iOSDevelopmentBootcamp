//
//  CoreDataProvider.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import CoreData
import Foundation

class CoreDataProviderSection31 {
    let persistentContainer: NSPersistentContainer

    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    // Single shared instance so the model is only loaded once
    static let shared = CoreDataProviderSection31()

    static var preview: CoreDataProviderSection31 = {
        let provider = CoreDataProviderSection31(inMemory: true)
        let context = provider.context

        let entertainment = Budget(context: context)
        entertainment.title = "Entertainment"
        entertainment.limit = 500
        entertainment.dateCreated = Date()
        
        let movie = Budget(context: context)
        movie.title = "Movie"
        movie.limit = 900
        movie.dateCreated = Date()

        do {
            try context.save()
        } catch { print(error) }
        return provider
    }()

    init(inMemory: Bool = false) {
        persistentContainer = NSPersistentContainer(name: "BudgetAppModel")

        if inMemory {
            persistentContainer.persistentStoreDescriptions.first!.url = URL(
                fileURLWithPath: "/dev/null"
            )

        }

        persistentContainer.loadPersistentStores { _, error in
            if let error {
                fatalError("Core Data store failed to initialize \(error)")
            }
        }
    }
}
