//
//  BudgetCategory+CoreDataClass.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 09/12/26.
//

import CoreData
import Foundation

@objc(BudgetCategory)
public class BudgetCategory: NSManagedObject {

    public override func awakeFromInsert() {
        self.dateCreated = Date()
    }

    var overSpent: Bool {
        remainingBudgetTotal < 0
    }

    var transactionTotal: Double {
        transactionsArray.reduce(0) { result, transaction in
            result + transaction.total
        }
    }

    var remainingBudgetTotal: Double {
        self.total - transactionTotal
    }
    
    static var all: NSFetchRequest<BudgetCategory> {
        let request = BudgetCategory.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "dateCreated", ascending: false)]
        return request
    }

    private var transactionsArray: [Transaction] {
        guard let transactions = transactions else {
            return []
        }
        let allTransactions = (transactions.allObjects as? [Transaction] ?? [])

        return allTransactions.sorted { t1, t2 in
            t1.dateCreated! > t2.dateCreated!
        }
    }
    
    static func byID(_ id: NSManagedObjectID) -> BudgetCategory {
        let vc = CoreDataManager.shared.viewContext
        guard let budgetCategory = vc.object(with: id) as? BudgetCategory else {
            fatalError("Id not found")
        }
        return budgetCategory
    }

    static func transactionsByCategoryRequest(_ budgetCategory: BudgetCategory)
        -> NSFetchRequest<Transaction>
    {
        let request = Transaction.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(key: "dateCreated", ascending: false)
        ]
        request.predicate = NSPredicate(format: "category = %@", budgetCategory)
        return request
    }
}
