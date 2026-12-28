//
//  S41ActorSelectionView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

/*
 https://developer.apple.com/sf-symbols/
 */

import SwiftData
import SwiftUI

struct S44ActorSelectionView: View {

    @Query(sort: \S44Actor.name, order: .forward)
    private var actors: [S44Actor]

    @Binding
    var selectedActors: Set<S44Actor>

    var body: some View {
        List(actors) { actor in
            let isSelected = selectedActors.contains(actor)
            HStack(spacing: 12) {
                S44Avatar(name: actor.name, size: 36)
                Text(actor.name)
                    .font(.body.weight(isSelected ? .semibold : .regular))
                Spacer()
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? AnyShapeStyle(S44Theme.brandGradient) : AnyShapeStyle(.secondary))
            }
            .contentShape(Rectangle())
            .onTapGesture {
                if !selectedActors.contains(actor) {
                    selectedActors.insert(actor)
                } else {
                    selectedActors.remove(actor)
                }
            }
            .listRowBackground(isSelected ? S44Theme.accent.opacity(0.12) : S44Theme.formRow)
        }
        .scrollContentBackground(.hidden)
        .overlay {
            if actors.isEmpty {
                ContentUnavailableView(
                    "No Actors",
                    systemImage: "person.crop.circle.badge.plus",
                    description: Text("Add an actor from the main screen first.")
                )
            }
        }
    }
}

struct S44ActorSelectionContainerView: View {
    
    @State private var selectedActors: Set<S44Actor> = []

    var body: some View {
        S44ActorSelectionView(selectedActors: $selectedActors)
    }
}

#Preview {
    // In-memory container seeded with sample actors so the list has entries.
    let container = try! ModelContainer(
        for: S44Movie.self, S44Actor.self, S44Review.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let names = ["Priti Zinta", "Shah Rukh Khan", "Aamir Khan", "Deepika Padukone", "Hrithik Roshan"]
    for name in names {
        container.mainContext.insert(S44Actor(name: name))
    }
    return S44ActorSelectionContainerView()
        .modelContainer(container)
}
