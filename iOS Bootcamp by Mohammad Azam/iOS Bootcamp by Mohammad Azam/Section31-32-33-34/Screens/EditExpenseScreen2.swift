//
//  EditExpenseScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 23/12/26.
//

import CoreData
import SwiftUI

struct EditExpenseScreen2: View {

    let expense: Expense

    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var expenseTitle: String = ""
    @State private var expenseAmount: Double?
    @State private var expenseQuantity: Int = 0
    @State private var expenseSelectedTags: Set<Tag> = []

    private func updateExpense() {
        expense.title = expenseTitle
        expense.amount = expenseAmount ?? 0.0
        expense.quantity = Int16(expenseQuantity)
        expense.tags = NSSet(array: Array(expenseSelectedTags))

        do {
            try context.save()
            dismiss()
        } catch {
            print(error)
        }
    }

    var body: some View {
        Form {
            TextField("Title", text: $expenseTitle)
            TextField("Amount", value: $expenseAmount, format: .number)
                .keyboardType(.numberPad)
            TextField("Quantity", value: $expenseQuantity, format: .number)
                .keyboardType(.numberPad)
            TagsView(selectedTags: $expenseSelectedTags)
        }

        .onAppear(perform: {
            expenseTitle = expense.title ?? ""
            expenseAmount = expense.amount
            expenseQuantity = Int(expense.quantity)
            if let tags = expense.tags {
                expenseSelectedTags = Set(tags.compactMap { $0 as? Tag })
            }

        })
        .toolbar(content: {
            ToolbarItem(
                placement: .topBarTrailing,
                content: {
                    Button(
                        "Update",
                        action: {
                            updateExpense()
                        }
                    )
                }
            )
            ToolbarItem(placement: .topBarLeading){
                Button("Cancel"){
                    dismiss()
                }
            }
        })
        .navigationTitle(expense.title ?? "")
    }
}

struct EditExpenseScreenContainer2: View {

    @FetchRequest(sortDescriptors: []) private var expenses:
        FetchedResults<Expense>

    var body: some View {
        NavigationStack {
            EditExpenseScreen2(expense: expenses[1])
        }
    }
}

#Preview {
    EditExpenseScreenContainer2().environment(
        \.managedObjectContext,
        CoreDataProviderSection31.preview.context
    )
}
