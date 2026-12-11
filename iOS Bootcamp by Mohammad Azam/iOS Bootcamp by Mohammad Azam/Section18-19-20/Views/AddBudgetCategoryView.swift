//
//  AddBudgetCategoryView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 09/12/26.
//

import CoreData
import SwiftUI

struct AddBudgetCategoryView: View {

    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    private let budgetCategory: BudgetCategory?

    //    @State private var title: String = ""
    //    @State private var total: Double = 100
    @State private var title: String
    @State private var total: Double
    @State private var messages: [String] = []

    init(budgetCategory: BudgetCategory? = nil) {
        self.budgetCategory = budgetCategory
        _title = State(initialValue: budgetCategory?.title ?? "")
        _total = State(initialValue: budgetCategory?.total ?? 100)
    }

    var isFormValid: Bool {
        messages.removeAll()

        if title.isEmpty {
            messages.append("Title is required")
        }

        if total <= 0 {
            messages.append("Total should be greater than 1")
        }

        return messages.count == 0
    }

    private func save() {

        //        let budgetCategory = BudgetCategory(context: viewContext)
        // Edit the existing category if one was provided, otherwise create a new one
        let budgetCategory =
            budgetCategory ?? BudgetCategory(context: viewContext)
        budgetCategory.title = title
        budgetCategory.total = total

        //save the context
        do {
            try viewContext.save()
            dismiss()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    private func saveOrUpdate(){
        if let budgetCategory {
            // update the existing budget category
            
            // get the budget that you need to update
            let budget = BudgetCategory.byID(budgetCategory.objectID)
            budget.title = title
            budget.total = total
        } else {
            // save the new budget category
            
            let budgetCategory = BudgetCategory(context: viewContext)
            budgetCategory.title = title
            budgetCategory.total = total
        }
        
        do {
            try viewContext.save()
            dismiss()
        } catch {
            print(error)
        }
    }

    var body: some View {
        Form {
            TextField("Title", text: $title)
            Slider(value: $total, in: 0...500, step: 50) {
                Text("Total")
            } minimumValueLabel: {
                Text("$0")
            } maximumValueLabel: {
                Text("$500")
            }
            Text(total as NSNumber, formatter: NumberFormatter.currency)
                .frame(maxWidth: .infinity, alignment: .center)

            ForEach(messages, id: \.self) { mesage in
                Text(mesage)
            }
        }
//        .onAppear {
//            if let budgetCategory {
//                title = budgetCategory.title ?? ""
//                total = budgetCategory.total
//            }
//        }

        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(
                    "Cancel",
                    action: {
                        dismiss()
                    }
                )
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    if isFormValid {
//                        save()
                        saveOrUpdate()
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        AddBudgetCategoryView()
    }
}
