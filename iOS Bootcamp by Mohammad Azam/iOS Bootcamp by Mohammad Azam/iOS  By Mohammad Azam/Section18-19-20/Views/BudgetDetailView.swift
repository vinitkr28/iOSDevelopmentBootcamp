//
//  BudgetDetailView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 10/12/26.
//

import CoreData
import SwiftUI

struct BudgetDetailView: View {

    let budgetCategory: BudgetCategory

    @State private var title: String = ""
    @State private var total: String = ""

    @Environment(\.managedObjectContext) private var viewContext

    var isFormValid: Bool {
        guard let totalIsDouble = Double(total) else { return false }

        return !title.isEmpty && !total.isEmpty && totalIsDouble > 0
    }

    private func saveTransaction() {
        do {
            let transaction = Transaction(context: viewContext)
            transaction.title = title
            transaction.total = Double(total)!
 
            budgetCategory.addToTransactions(transaction)
            try viewContext.save()
            
            // reset the title and the total
            title = ""
            total = ""
        } catch {
            print(error)
        }

    }

    private func deleteTransaction(_ transaction: Transaction) {
        viewContext.delete(transaction)
        do {
            try viewContext.save()
        } catch {
            print(error)
        }
    }

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                VStack(alignment: .leading) {
                    Text(budgetCategory.title ?? "").font(.largeTitle)
                    HStack {
                        Text("Budget:")
                        //                        Text(budgetCategory.total, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        //                        Text(String(budgetCategory.total ?? "0.0") as NSNumber, formatter: NumberFormatter.currency)
                        Text(
                            budgetCategory.total as NSNumber,
                            formatter: NumberFormatter.currency
                        )
                    }.fontWeight(.bold)
                }
            }
            Form {
                SwiftUI.Section {
                    TextField("Title", text: $title)
                    //                    TextField("Total:", value: $total, format: .number).keyboardType(.decimalPad)
                    TextField("Total:", text: $total)
                } header: {
                    Text("Add Transaction")
                }

                HStack {
                    Spacer()
                    Button("Save Transaction") {
                        saveTransaction()
                    }.disabled(!isFormValid)
                        .buttonStyle(.bordered)
                    Spacer()
                }

                /*
                HStack {
                    Spacer()
                    Button("Save Transaction") {
                        saveTransaction()
                    }.disabled(!isFormValid)
                    Spacer()
                }
                */
            }
//            .frame(maxHeight: 300)
            .frame(maxHeight: .infinity)
            .padding([.bottom], 20)

            VStack {

                // Display summary of the budget category
                BudgetSummaryView(budgetCategory: budgetCategory)

                // Display the transaction
                TransactionListView(
                    request: BudgetCategory.transactionsByCategoryRequest(
                        budgetCategory
                    ),
                    onDeleteTransaction: deleteTransaction
                )
                //            title = ""
                //            total = ""
            }
            Spacer()
        }.padding()
    }
}

#Preview {
    BudgetDetailView(
        budgetCategory: BudgetCategory(
            context: CoreDataManager.shared.viewContext
        )
    )
}
