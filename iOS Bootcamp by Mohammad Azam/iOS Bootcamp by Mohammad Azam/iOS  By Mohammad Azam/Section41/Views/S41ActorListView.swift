//
//  ActorListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S41ActorListView: View {

    @Environment(\.modelContext) private var context

    let actors: [S41Actor]

    var body: some View {
        List(actors) { actor in
            //            Text(actor.name)
            NavigationLink(value: actor) {
                S41ActorCellView(actor: actor)
            }
        }.navigationDestination(for: S41Actor.self) { actor in
            // Navigation destinations are presented by the NavigationStack, which
            // sits above the .modelContainer, so @Query in the pushed screen would
            // see no container (and return nothing). Pass the context down explicitly.
            S41ActorDetailScreen(actor: actor)
                .modelContext(context)
        }
    }
}

#Preview {
    let actor = S41Actor(name: "Akshay K")
    S41ActorListView(actors: [actor])
}
