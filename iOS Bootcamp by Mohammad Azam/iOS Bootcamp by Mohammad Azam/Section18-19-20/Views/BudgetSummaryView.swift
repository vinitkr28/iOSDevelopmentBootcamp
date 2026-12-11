//
//  BudgetSummaryView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 10/12/26.
//

import SwiftUI

struct BudgetSummaryView: View {

//    let budgetCategory: BudgetCategory
    @ObservedObject var budgetCategory: BudgetCategory

    var body: some View {
        VStack {
            Text(
                "\(budgetCategory.overSpent ? "Overspent": "Remaining") \(Text(budgetCategory.remainingBudgetTotal as NSNumber, formatter: NumberFormatter.currency))"
            )
            .frame(maxWidth: .infinity)
            .fontWeight(.bold)
            .foregroundColor(budgetCategory.overSpent ? .red : .green)
        }
    }
}

//#Preview {
//    BudgetSummaryView()
//}
