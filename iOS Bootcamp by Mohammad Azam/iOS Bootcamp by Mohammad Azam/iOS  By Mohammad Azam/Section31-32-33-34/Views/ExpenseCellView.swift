//
//  ExpenseCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 20/12/26.
//

import CoreData
import SwiftUI

struct ExpenseCellView: View {
//    let expense: Expense
    @ObservedObject var expense: Expense

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(expense.title ?? "")
                Text("(Qty:\(expense.quantity), Amt:\(expense.amount.formatted(.number.precision(.fractionLength(2)))))")
                Spacer()
//                Text(expense.amount,format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
                Text(expense.total,format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
            }.contentShape(Rectangle())
            ScrollView(.horizontal) {
                HStack {
                    ForEach(Array(expense.tags as? Set<Tag> ?? [])) { tag in
                        Text(tag.name ?? "")
                            .font(.caption)
                            .padding(6)
                            .foregroundStyle(.white)
                            .background(.blue)
                            .clipShape(
                                RoundedRectangle(
                                    cornerRadius: 16.0,
                                    style: .continuous
                                )
                            )
                    }
                }

            }
        }
    }
}

struct ExpenseCellViewContainer: View {

    @FetchRequest(sortDescriptors: []) private var expenses:
        FetchedResults<Expense>

    var body: some View {
        ExpenseCellView(expense: expenses[1])
    }
}

#Preview {
    ExpenseCellViewContainer().environment(
        \.managedObjectContext,
        CoreDataProviderSection31.preview.context
    )
}
