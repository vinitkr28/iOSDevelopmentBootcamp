//
//  BudgetListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 10/12/26.
//

import CoreData
import SwiftUI

struct BudgetListView: View {

    let budgetCategoryResult: FetchedResults<BudgetCategory>
    let onDeleteBudgetCategory: (BudgetCategory) -> Void
    let onEditBudgetCategory: (BudgetCategory) -> Void

    var body: some View {
        List {
            if !budgetCategoryResult.isEmpty {
                ForEach(budgetCategoryResult) { budgetCategory in
                    NavigationLink(value: budgetCategory) {
                        HStack {
                            Text(budgetCategory.title ?? "")
                            Spacer()
                            VStack(alignment: .trailing, spacing: 10) {
                                Text(
                                    budgetCategory.total as NSNumber,
                                    formatter: NumberFormatter.currency
                                )
                                Text(
                                    "\(budgetCategory.overSpent ? "Overspent": "Remaining") \(Text(budgetCategory.remainingBudgetTotal as NSNumber, formatter: NumberFormatter.currency))"
                                )
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .fontWeight(.bold)
                                .foregroundColor(
                                    budgetCategory.overSpent ? .red : .green
                                )
                            }
                        }
                        .contentShape(Rectangle())
                        .onLongPressGesture{
                            onEditBudgetCategory(budgetCategory)
                        }
//                        .contentShape(Rectangle())
                    }
                }.onDelete { indexSet in
                    indexSet.map {
                        budgetCategoryResult[$0]
                    }.forEach(onDeleteBudgetCategory)
                }
            } else {
                Text("No budget category exists.")
            }
        }
        .listStyle(.plain)
        .navigationDestination(for: BudgetCategory.self) { budgetCategory in
            BudgetDetailView(budgetCategory: budgetCategory)
        }
    }
}
