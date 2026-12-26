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
        milk.quantity = 2
        milk.dateCreated = Date()
        groceries.addToExpenses(milk)
        
        let cookie = Expense(context: context)
        cookie.title = "Cookie"
        cookie.amount = 3.50
        cookie.dateCreated = Date()
        groceries.addToExpenses(cookie)
        
        // list of expenses
        let foodItems = ["Burger", "Fries", "Nachos", "Noodles", "Popcorn", "Tacos", "Sushi", "Pizza", "Frozen Yogurt"]
        
        for foodItem in foodItems {
            let expense = Expense(context: context)
            expense.title = foodItem
            expense.amount = Double.random(in: 8...100)
            expense.quantity = Int16.random(in: 1...12)
            expense.dateCreated = Date()
            expense.budget = groceries
        }
        
        // insert tags
        for commonTag in TagSeeder.commonTags {
            let tag = Tag(context: context)
            tag.name = commonTag
            if let tagName = tag.name, ["Food", "Groceries"].contains(tagName) {
                cookie.addToTags(tag)
            }
            
            if let tagName = tag.name, ["Health"].contains(tagName) {
                milk.addToTags(tag)
            }
        }
        
        do {
            try context.save()
        } catch { print(error) }
        return provider
    }()

    // Load the model once. Every NSPersistentContainer(name:) call otherwise
    // creates its own NSManagedObjectModel instance, and entities from one
    // instance can't be used with a context backed by another.
    private static let model: NSManagedObjectModel = {
        guard
            let url = Bundle.main.url(forResource: "BudgetAppModel", withExtension: "momd"),
            let model = NSManagedObjectModel(contentsOf: url)
        else {
            fatalError("Failed to load BudgetAppModel")
        }
        return model
    }()

    init(inMemory: Bool = false) {
        persistentContainer = NSPersistentContainer(
            name: "BudgetAppModel",
            managedObjectModel: Self.model
        )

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
