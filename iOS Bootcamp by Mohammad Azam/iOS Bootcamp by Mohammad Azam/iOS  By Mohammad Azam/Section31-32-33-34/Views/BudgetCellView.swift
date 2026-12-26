//
//  BudgetCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import SwiftUI

struct BudgetCellView: View {
    let budget: Budget
    var body: some View {

        HStack(spacing: 12) {
            Image(systemName: "creditcard.fill")
                .font(.title3)
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(Color.green.gradient, in: Circle())
            Text(budget.title ?? "")
                .font(.headline)
                .foregroundStyle(.primary)
            Spacer()
            Text(budget.limit as NSNumber, formatter: NumberFormatter.currency)
                .font(.subheadline.weight(.semibold)).foregroundStyle(.green)
        }
        .padding(.vertical, 6)

    }
}

/*

 Text("$\(budget.limit)")
 Text(budget.limit, format: .currency(code: "INR"))
 Text(budget.limit, format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
 Text(budget.limit as NSNumber, formatter: NumberFormatter.currency)

 */
