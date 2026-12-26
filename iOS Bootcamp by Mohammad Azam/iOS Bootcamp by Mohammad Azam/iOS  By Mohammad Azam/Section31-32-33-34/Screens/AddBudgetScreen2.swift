//
//  AddBudgetScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 17/12/26.
//

import SwiftUI
import CoreData
//public import CoreData

struct AddBudgetScreen2: View {

    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var limit: Double?
    
    @State private var errorMessage: String = ""
    @State private var shakeCount: Int = 0

    private var isValidForm: Bool {
        //        !title.isEmptyOrWhitespace && limit != nil && Double(limit ?? 0.0) > 0
        !title.isEmptyOrWhitespace && limit != nil && Double(limit!) > 0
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

    var body: some View {
        Form {
            Text("New Budget").font(.title)
            //                .presentationDetents([.medium])
            TextField("Title", text: $title)
            TextField("Limit", value: $limit, format: .number).keyboardType(
                .numberPad
            )
            Button {
                if !Budget.exists(context: context, title: title) {
                    // save budget
                    saveBudget()
                } else {
                    errorMessage = "Budget title already exists."
                    shake()
                }
            } label: {
                Text("Save").frame(maxWidth: .infinity)
            }.buttonStyle(.borderedProminent)
                .disabled(!isValidForm)
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .font(.system(size: 12, weight: .light, design: .serif))
                    .italic()
                    .foregroundStyle(.red)
                    .modifier(ShakeEffect(animatableData: CGFloat(shakeCount)))
                    // Haptic "error" vibration on every shake
                    .sensoryFeedback(.error, trigger: shakeCount)
            }
        }
        // Hide the error message as soon as the user starts typing a title again
        .onChange(of: title) {
            errorMessage = ""
        }
        .presentationDetents([.medium])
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
    NavigationStack {
        AddBudgetScreen()
    }.environment(
        \.managedObjectContext,
        CoreDataProviderSection31(inMemory: true).context
    )
}
