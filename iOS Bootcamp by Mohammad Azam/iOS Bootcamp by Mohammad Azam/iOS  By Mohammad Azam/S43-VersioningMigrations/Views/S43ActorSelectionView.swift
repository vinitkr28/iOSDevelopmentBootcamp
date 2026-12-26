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

struct S43ActorSelectionView: View {

    @Query(sort: \S43Actor.name, order: .forward)
    private var actors: [S43Actor]

    @Binding
    var selectedActors: Set<S43Actor>

    var body: some View {
        List(actors) { actor in
            HStack {
                Image(
                    systemName: selectedActors.contains(actor)
                        ? "checkmark.square" : "square"
                )
                .onTapGesture {
                    if !selectedActors.contains(actor) {
                        selectedActors.insert(actor)
                    } else {
                        selectedActors.remove(actor)
                    }
                }
                Text(actor.name)
            }
        }
    }
}
