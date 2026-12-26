//
//  S41ActorCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S43ActorCellView: View {

    let actor: S43Actor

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
    let actor = S43Actor(name: "Johney Lever")
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ =
        actor.movies = [
            S43Movie(title: "Hera Pheri", year: 2000),
            S43Movie(title: "Phir Hera Pheri", year: 2006),
            S43Movie(title: "Golmaal", year: 2006),
            S43Movie(title: "Golmaal Return", year: 2008),
            S43Movie(title: "Housefull", year: 2010),
        ]
    S43ActorCellView(actor: actor)
        .modelContainer(for: [S43Movie.self, S43Actor.self, S43Review.self])
}
