//
//  BudgetListScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import CoreData
import SwiftUI

struct BudgetListScreen: View {

    let section: Section

    @State private var isPressed: Bool = false

    @FetchRequest(sortDescriptors: []) private var budgets:
        FetchedResults<Budget>

    var body: some View {
        View3(budgets: budgets)
    }
}

/*
struct BudgetCellView: View {
    let budget: Budget
    var body: some View {
        HStack {
            Text(budget.title ?? "")
            Spacer()
//            Text("$\(budget.limit)")
//            Text(budget.limit, format: .currency(code: "INR"))
//            Text(budget.limit, format: .currency(code: Locale.current.currency?.identifier ?? "INR"))
            Text(budget.limit as NSNumber, formatter: NumberFormatter.currency)
        }
    }
}
*/

#Preview {
    let section = sections.first { $0.id == 31 }
    NavigationStack {
        BudgetListScreen(section: section!)
    }.environment(
        \.managedObjectContext,
        CoreDataProviderSection31.preview.context
    )
}

struct View1: View {

    let budgets: FetchedResults<Budget>
    @State private var isPressed: Bool = false
    var body: some View {
        VStack {
            //            Text("Budget will be displayed here...")
            List(budgets) { budget in
                NavigationLink {
                    BudgetDetailScreen(budget: budget)
                } label: {
                    BudgetCellView(budget: budget)
                }
            }

        }.navigationTitle("Budget App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Styled title: same title size as before, with a green gradient and rounded design
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "creditcard.fill")
                            .foregroundStyle(.green)
                        Text("Budget App")
                            .font(
                                .system(
                                    .title3,
                                    design: .rounded,
                                    weight: .bold
                                )
                            )
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.green, .teal],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isHeader)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Budget") {
                        isPressed = true
                    }
                }
            }
            .sheet(isPresented: $isPressed) {
                AddBudgetScreen()
            }
    }
}

struct View2: View {

    let budgets: FetchedResults<Budget>
    @State private var isPressed: Bool = false

    var body: some View {
        VStack {
            //            Text("Budget will be displayed here...")
            List(budgets) { budget in
                NavigationLink {
                    BudgetDetailScreen(budget: budget)
                } label: {
                    BudgetCellView(budget: budget)
                }

            }

        }.navigationTitle("Budget App")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Budget") {
                        isPressed = true
                    }
                }
            }
            .sheet(isPresented: $isPressed) {
                AddBudgetScreen()
            }
    }
}

struct View3: View {

    let budgets: FetchedResults<Budget>
    @State private var isPressed: Bool = false

    var body: some View {
        Group {
            if budgets.isEmpty {
                ContentUnavailableView(
                    "No Budgets Yet",
                    systemImage: "wallet.bifold",
                    description: Text(
                        "Tap the + button to add your first budget."
                    )
                )
            } else {
                List(budgets) { budget in
                    NavigationLink(
                        destination: {
                            BudgetDetailScreen(budget: budget)
                        },
                        label: {
                            BudgetCellView(budget: budget)
                                .listRowSeparator(.hidden)
                                .listRowBackground(
                                    RoundedRectangle(
                                        cornerRadius: 14,
                                        style: .continuous
                                    )
                                    .fill(
                                        Color(.secondarySystemGroupedBackground)
                                    )
                                    .padding(.vertical, 4)
                                )
                        }
                    )

                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .background(Color(.systemGroupedBackground))
        .tint(.green)
        .navigationTitle("Budget App")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isPressed = true
                } label: {
                    Label("Add Budget", systemImage: "plus.circle.fill")
                }
            }
        }
        .sheet(isPresented: $isPressed) {
            AddBudgetScreen()
        }
    }
}
