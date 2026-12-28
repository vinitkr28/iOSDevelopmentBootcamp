//
//  ActorListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S44ActorListView: View {

    @Environment(\.modelContext) private var context

    let actors: [S44Actor]

    var body: some View {
        List(actors) { actor in
            //            Text(actor.name)
            NavigationLink(value: actor) {
                S44ActorCellView(actor: actor)
            }
            .listRowBackground(S44RowCard())
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .overlay {
            if actors.isEmpty {
                ContentUnavailableView(
                    "No Actors",
                    systemImage: "person.crop.circle.badge.plus",
                    description: Text("Tap Add Actor to create one.")
                )
            }
        }
        .navigationDestination(for: S44Actor.self) { actor in
            // Navigation destinations are presented by the NavigationStack, which
            // sits above the .modelContainer, so @Query in the pushed screen would
            // see no container (and return nothing). Pass the context down explicitly.
            S44ActorDetailScreen(actor: actor)
                .modelContext(context)
        }
    }
}

#Preview {
    let actor = S44Actor(name: "Akshay K")
    S44ActorListView(actors: [actor])
}
