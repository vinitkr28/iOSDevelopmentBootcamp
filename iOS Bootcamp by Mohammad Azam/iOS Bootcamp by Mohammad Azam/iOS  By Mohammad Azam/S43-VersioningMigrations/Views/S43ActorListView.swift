//
//  ActorListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S43ActorListView: View {

    @Environment(\.modelContext) private var context

    let actors: [S43Actor]

    var body: some View {
        List(actors) { actor in
            //            Text(actor.name)
            NavigationLink(value: actor) {
                S43ActorCellView(actor: actor)
            }
        }.navigationDestination(for: S43Actor.self) { actor in
            // Navigation destinations are presented by the NavigationStack, which
            // sits above the .modelContainer, so @Query in the pushed screen would
            // see no container (and return nothing). Pass the context down explicitly.
            S43ActorDetailScreen(actor: actor)
                .modelContext(context)
        }
    }
}

#Preview {
    let actor = S43Actor(name: "Akshay K")
    S43ActorListView(actors: [actor])
}
