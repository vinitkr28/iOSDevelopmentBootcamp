//
//  Sec18.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import CoreData
import SwiftUI

struct BudgetAppScreen: View {
    let section: Section

    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: []) private var budgetCategoryResults:
        FetchedResults<BudgetCategory>

    @State private var isPresented: Bool = false

    var total: Double {
        budgetCategoryResults.reduce(0) { result, budgetCategory in
            return result + budgetCategory.total
        }
    }

    private func deleteBudgetCategory(budgetCategory: BudgetCategory) {
        viewContext.delete(budgetCategory)
        do {
            try viewContext.save()
        } catch {
            print(error)
        }
    }

    var body: some View {
        VStack {
            Text(total as NSNumber, formatter: NumberFormatter.currency)
                .fontWeight(.bold)
            /*
                        List(budgetCategoryResults) { budgetCategory in
                            Text(budgetCategory.title ?? "")
                        }
             */

            /*
            BudgetListView(
                budgetCategoryResult: budgetCategoryResults,
                onDeleteBudgetCategory: { budgetCategory in
                    deleteBudgetCategory(budgetCategory: budgetCategory)
                }
            )
            */

            BudgetListView(
                budgetCategoryResult: budgetCategoryResults,
                onDeleteBudgetCategory: deleteBudgetCategory
            )
        }
        .sheet(isPresented: $isPresented) {
            NavigationStack {
                AddBudgetCategoryView()
            }
        }
        .toolbar {
            ToolbarItem(
                placement: .navigationBarTrailing,
                content: {
                    Button("Add Category") {
                        isPresented = true
                    }
                }
            )
        }.padding()
    }
}

#Preview {
    let section18 = Section(
        id: 18,
        title: "Section 18",
        name: "Budget App 1",
        description:
            "MV Pattern: Budget App - Setting Up Core Data and Adding Budget Categories",
        subSections: [
            "84. What we will be building?",
            "85. Creating Core Data Models",
            "86. Setting Up the Core Data Manager",
            "87. Adding a New Budget Category",
            "88. Displaying Budget Categories",
            "89. Implementing BudgetListView",
            "90. Deleting a Budget Category",
            "91. Preview, Dismiss and Refactoring",
        ]
    )

    NavigationStack {
        BudgetAppScreen(section: section18)
    }.environment(\.managedObjectContext, CoreDataManager.shared.viewContext)
}
