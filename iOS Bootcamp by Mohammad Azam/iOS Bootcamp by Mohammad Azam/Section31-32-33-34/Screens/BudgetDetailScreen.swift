//
//  BudgetDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 19/12/26.
//

import CoreData
import SwiftUI

struct BudgetDetailScreen: View {

    let budget: Budget

    @Environment(\.managedObjectContext) private var context

    @State private var title: String = ""
    @State private var amount: Double?
    @State private var quantity: Int?

    @State private var expenseToEdit: Expense?
    @State private var selectedTag: Set<Tag> = []

    @FetchRequest(sortDescriptors: []) private var expenses:
        FetchedResults<Expense>

    init(budget: Budget) {
        self.budget = budget
        _expenses = FetchRequest(
            sortDescriptors: [],
            predicate: NSPredicate(format: "budget == %@", budget)
        )
    }

    private var isFormValid: Bool {
        !title.isEmptyOrWhitespace && amount != nil && Double(amount!) > 0
            && !selectedTag.isEmpty && quantity != nil && Int(quantity!) > 0
    }
    /*

    private var total: Double {
        return expenses.reduce(0) { result, expense in
            expense.amount + result
        }
    }

    private var remaining: Double {
        budget.limit - total
    }
     */

    private func addExpense() {
        let expense = Expense(context: context)
        expense.title = title
        expense.amount = amount ?? 0.0
        expense.quantity = Int16(quantity ?? 0)
        expense.dateCreated = Date()
        expense.tags = NSSet(array: Array(selectedTag))

        budget.addToExpenses(expense)

        do {
            try context.save()
            title = ""
            amount = nil
        } catch {
            print(error.localizedDescription)
        }
    }

    private func deleteExpense(_ indexSet: IndexSet) {
        indexSet.forEach { index in
            let expense = expenses[index]
            context.delete(expense)
        }

        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }

    }

    var body: some View {
        VStack {
            Text(budget.limit as NSNumber, formatter: NumberFormatter.currency)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
        }
        Form {
            // Qualified because the project defines its own `Section` struct.
            SwiftUI.Section("New expense") {
                TextField("Title", text: $title)
                TextField("Amount", value: $amount, format: .number)
                    .keyboardType(.numberPad)
                TextField("Quantity", value: $quantity, format: .number)
                    .keyboardType(.numberPad)

                TagsView(selectedTags: $selectedTag)

                Button(
                    action: {
                        addExpense()
                    },
                    label: {
                        // Stretch the label so the prominent background fills the row.
                        Text("Save")
                            .frame(maxWidth: .infinity)
                    }
                ).buttonStyle(.borderedProminent).disabled(!isFormValid)
            }
            SwiftUI.Section("Expenses") {
                //                List(budget.expenses?.allObjects as? [Expense] ?? []) { expense in
                //                    Text(expense.title ?? "")
                //                }

                List {
                    VStack(alignment: .leading) {
                        HStack {
                            Spacer()
                            //                            Text("Total")
                            Text("Spent")
                            //                        Text(total, format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
                            //                            Text(total as NSNumber,formatter: NumberFormatter.currency)
                            Text(
                                budget.spent as NSNumber,
                                formatter: NumberFormatter.currency
                            )
                            Spacer()
                        }
                        HStack {
                            Spacer()
                            Text("Remaining")
                            //                            Text(remaining as NSNumber,formatter: NumberFormatter.currency).foregroundStyle(remaining < 0 ? .red : .green)
                            Text(
                                budget.remaining as NSNumber,
                                formatter: NumberFormatter.currency
                            ).foregroundStyle(
                                budget.remaining < 0 ? .red : .green
                            )
                            Spacer()
                        }

                    }
                    ForEach(expenses) { expense in
                        ExpenseCellView(expense: expense)
                            .onLongPressGesture {
                                expenseToEdit = expense
                            }
                    }.onDelete(perform: deleteExpense)

                }
            }
        }.navigationTitle(budget.title ?? "")
        /*
            .sheet(
                item: $expenseToEdit,
                onDismiss: {
                    // call context.save()
                },
                content: { expenseToEdit in
                    NavigationStack {
                        EditExpenseScreen(expense: expenseToEdit)
                    }
                }
            )
        */
            .sheet(item: $expenseToEdit) { expenseToEdit in
                NavigationStack {
                    EditExpenseScreen(expense: expenseToEdit)
                }
            }
    }
}

#if DEBUG
    // Debug-only content: compiled out of release builds
    struct BudgetDetailScreenContainer: View {

        @FetchRequest(sortDescriptors: []) private var budgets:
            FetchedResults<Budget>

        var body: some View {
            //        BudgetDetailScreen(budget: budgets[0])
            BudgetDetailScreen(
                budget: budgets.first(where: { $0.title == "Groceries" })!
            )
        }
    }

    #Preview {
        NavigationStack {
            BudgetDetailScreenContainer()
        }
        .environment(
            \.managedObjectContext,
            CoreDataProviderSection31.preview.context
        )
    }
#endif
