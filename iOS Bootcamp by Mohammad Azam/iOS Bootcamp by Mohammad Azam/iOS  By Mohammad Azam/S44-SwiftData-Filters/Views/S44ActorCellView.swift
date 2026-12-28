//
//  S41ActorCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S44ActorCellView: View {

    let actor: S44Actor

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
    let actor = S44Actor(name: "Johney Lever")
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ =
        actor.movies = [
            S44Movie(title: "Hera Pheri", year: 2000, genre: .comedy),
            S44Movie(title: "Phir Hera Pheri", year: 2006, genre: .comedy),
            S44Movie(title: "Golmaal", year: 2006, genre: .comedy),
            S44Movie(title: "Golmaal Return", year: 2008, genre: .comedy),
            S44Movie(title: "Housefull", year: 2010, genre: .comedy),
        ]
    S44ActorCellView(actor: actor)
        .modelContainer(for: [S44Movie.self, S44Actor.self, S44Review.self])
}
