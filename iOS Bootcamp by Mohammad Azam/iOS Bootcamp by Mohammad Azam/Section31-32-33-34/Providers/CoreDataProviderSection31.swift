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
        
        let groceries = Budget(context: context)
        groceries.title = "Groceries"
        groceries.limit = 200
        groceries.dateCreated = Date()
        
        let milk = Expense(context: context)
        milk.title = "Milk"
        milk.amount = 5.45
        milk.dateCreated = Date()
        groceries.addToExpenses(milk)
        
        let cookie = Expense(context: context)
        cookie.title = "Cookie"
        cookie.amount = 3.50
        cookie.dateCreated = Date()
        groceries.addToExpenses(cookie)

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
