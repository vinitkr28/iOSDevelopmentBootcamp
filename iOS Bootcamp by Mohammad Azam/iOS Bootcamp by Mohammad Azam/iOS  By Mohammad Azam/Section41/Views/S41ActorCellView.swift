//
//  S41ActorCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S41ActorCellView: View {

    let actor: S41Actor

    var body: some View {
        VStack(alignment: .leading) {
            Text(actor.name).font(.subheadline)
            Text(actor.movies.map { $0.title }, format: .list(type: .and)).font(
                .caption
            )
        }
    }
}

#Preview {
    let actor = S41Actor(name: "Johney Lever")
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ =
        actor.movies = [
            S41Movie(title: "Hera Pheri", year: 2000),
            S41Movie(title: "Phir Hera Pheri", year: 2006),
            S41Movie(title: "Golmaal", year: 2006),
            S41Movie(title: "Golmaal Return", year: 2008),
            S41Movie(title: "Housefull", year: 2010),
        ]
    S41ActorCellView(actor: actor)
        .modelContainer(for: [S41Movie.self, S41Actor.self, S41Review.self])
}
