//
//  HilkesScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.
//

import SwiftUI

struct HilkesScreen: View {

    let section: Section

    let hikes = [
        Hike(name: "Event 1", photo: "event_2", miles: 2),
        Hike(name: "Event 2", photo: "event_3", miles: 4),
        Hike(name: "Event 3", photo: "event_4", miles: 6),
    ]

    var body: some View {

        //        List(hikes) { hike in
        //            HikeCellView(hike: hike)
        //        }

        // No NavigationStack here: this screen is already pushed inside ContentView's stack.
        List(hikes) { hike in
            NavigationLink(value: hike) {
                HikeCellView(hike: hike)
            }
        }.navigationTitle("Hikes")
            .navigationDestination(for: Hike.self) { hike in
                HikeDetailScreen(hike: hike)
            }
    }
}

struct HikeCellView: View {
    let hike: Hike
    var body: some View {
        HStack(alignment: .top) {
            Image(hike.photo)
                .resizable()
                .aspectRatio(contentMode: .fit)

                //                    .clipShape(Circle())
                .clipShape(
                    RoundedRectangle(cornerRadius: 16.0, style: .continuous)
                )
                //                    .frame(width: 50, height: 50)
                .frame(width: 50)
            VStack(alignment: .leading) {
                Text(hike.name)
                Text("\(hike.miles.formatted()) miles")
            }
        }
    }
}

#Preview {
    HilkesScreen(
        section: Section(
            id: 10,
            title: "Section 10",
            name: "Hike",
            description: ""
        )
    )
}
