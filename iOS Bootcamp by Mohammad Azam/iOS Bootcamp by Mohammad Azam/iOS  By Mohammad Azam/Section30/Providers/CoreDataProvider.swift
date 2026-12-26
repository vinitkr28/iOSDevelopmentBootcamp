//
//  CoreDataProvider.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 15/12/26.
//

import CoreData
import SwiftUI

class CoreDataProvider {

    let persisrentContainer: NSPersistentContainer

    var viewContext: NSManagedObjectContext {
        persisrentContainer.viewContext
    }

    static var preview: CoreDataProvider = {
        let provider = CoreDataProvider(inMemory: true)
        let viewContext = provider.viewContext

        for index in 1..<10 {
            let todoItem = TodoItem(context: viewContext)
            todoItem.title = "TodoItem \(index)"
        }
        do {
            try viewContext.save()
        } catch {
            print(error)
        }

        return preview
    }()

    init(inMemory: Bool = false) {
        persisrentContainer = NSPersistentContainer(name: "Todomodel")

        if inMemory {
            persisrentContainer.persistentStoreDescriptions.first?.url = URL(
                fileURLWithPath: "/dev/null"
            )
        }

        persisrentContainer.loadPersistentStores { _, error in
            if let error {
                fatalError("Core Data store failed to initialize \(error)")
            }
        }
    }
}
