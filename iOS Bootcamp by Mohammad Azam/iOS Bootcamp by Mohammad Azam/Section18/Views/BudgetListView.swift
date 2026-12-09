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

    var body: some View {
        List {
            if !budgetCategoryResult.isEmpty {
                ForEach(budgetCategoryResult) { budgetCategory in
                    HStack {
                        Text(budgetCategory.title ?? "")
                        Spacer()
                        VStack {
                            Text(
                                budgetCategory.total as NSNumber,
                                formatter: NumberFormatter.currency
                            )
                        }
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
    }
}
