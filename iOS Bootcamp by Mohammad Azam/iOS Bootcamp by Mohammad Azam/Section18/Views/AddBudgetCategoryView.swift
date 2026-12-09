//
//  AddBudgetCategoryView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 09/12/26.
//

import SwiftUI
import CoreData

struct AddBudgetCategoryView: View {

    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var total: Double = 100
    @State private var messages: [String] = []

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

        let budgetCategory = BudgetCategory(context: viewContext)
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
        }.toolbar {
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
                        save()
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
