//
//  S41ActorCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S42ActorCellView: View {

    let actor: S42Actor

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
    let actor = S42Actor(name: "Johney Lever")
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ =
        actor.movies = [
            S42Movie(title: "Hera Pheri", year: 2000),
            S42Movie(title: "Phir Hera Pheri", year: 2006),
            S42Movie(title: "Golmaal", year: 2006),
            S42Movie(title: "Golmaal Return", year: 2008),
            S42Movie(title: "Housefull", year: 2010),
        ]
    S42ActorCellView(actor: actor)
        .modelContainer(for: [S42Movie.self, S42Actor.self, S42Review.self])
}
