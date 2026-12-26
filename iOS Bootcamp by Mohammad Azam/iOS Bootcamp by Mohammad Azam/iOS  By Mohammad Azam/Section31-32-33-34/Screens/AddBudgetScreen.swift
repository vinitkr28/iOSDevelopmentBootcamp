//
//  AddBudgetScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import SwiftUI
import CoreData
//public import CoreData

struct AddBudgetScreen: View {

    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var limit: Double?
    
    @State private var errorMessage: String = ""
    @State private var shakeCount: Int = 0
    @FocusState private var focusedField: Field?

    private enum Field { case title, limit }

    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }

    private var isValidForm: Bool {
        //        !title.isEmptyOrWhitespace && limit != nil && Double(limit ?? 0.0) > 0
        !title.isEmptyOrWhitespace && (limit ?? 0) > 0
    }
    
    private func saveBudget() {
        let budget = Budget(context: context)
        budget.title = title
        budget.limit = limit ?? 0.0
        budget.dateCreated = Date()
        
        do {
            try context.save()
            errorMessage = ""
            dismiss()
        } catch {
            errorMessage = "Unable to save the budget."
            shake()
        }
    }

    /// Bumps the counter on the next run loop (so the error text is already in the
    /// hierarchy) and animates it, which drives the shake effect.
    private func shake() {
        Task { @MainActor in
            withAnimation(.linear(duration: 0.4)) {
                shakeCount += 1
            }
        }
    }

    private func submit() {
        guard isValidForm else { return }
        if Budget.exists(context: context, title: title.trimmingCharacters(in: .whitespacesAndNewlines)) {
            errorMessage = "A budget with this title already exists."
            shake()
        } else {
            saveBudget()
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                SwiftUI.Section {
                    HStack(spacing: 12) {
                        Image(systemName: "tag.fill")
                            .foregroundStyle(.tint)
                            .frame(width: 24)
                        TextField("e.g. Groceries", text: $title)
                            .focused($focusedField, equals: .title)
                            .textInputAutocapitalization(.words)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .limit }
                    }
                    HStack(spacing: 12) {
                        Image(systemName: "dollarsign.circle.fill")
                            .foregroundStyle(.tint)
                            .frame(width: 24)
                        TextField(
                            "Monthly limit",
                            value: $limit,
                            format: .currency(code: currencyCode)
                        )
                        .focused($focusedField, equals: .limit)
                        .keyboardType(.decimalPad)
                    }
                } header: {
                    Text("Details")
                } footer: {
                    Text("Give your budget a name and set how much you plan to spend.")
                }

                if !errorMessage.isEmpty {
                    SwiftUI.Section {
                        Label(errorMessage, systemImage: "exclamationmark.triangle.fill")
                            .font(.subheadline)
                            .foregroundStyle(.red)
                            .modifier(ShakeEffect(animatableData: CGFloat(shakeCount)))
                            // Haptic "error" vibration on every shake
                            .sensoryFeedback(.error, trigger: shakeCount)
                    }
                }

                SwiftUI.Section {
                    Button(action: submit) {
                        Text("Save Budget")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!isValidForm)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }
            }
            .navigationTitle("New Budget")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { focusedField = nil }
                }
            }
            .onAppear { focusedField = .title }
            // Hide the error message as soon as the user edits the title again
            .onChange(of: title) {
                errorMessage = ""
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}

/// Horizontal shake: each whole step of `animatableData` is one full shake.
fileprivate struct ShakeEffect: GeometryEffect {
    var travel: CGFloat = 8
    var shakesPerUnit: CGFloat = 3
    var animatableData: CGFloat

    func effectValue(size: CGSize) -> ProjectionTransform {
        let offset = travel * sin(animatableData * .pi * shakesPerUnit * 2)
        return ProjectionTransform(CGAffineTransform(translationX: offset, y: 0))
    }
}

#Preview {
    AddBudgetScreen()
        .environment(
        \.managedObjectContext,
        CoreDataProviderSection31(inMemory: true).context
    )
}
