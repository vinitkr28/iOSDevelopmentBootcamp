//
//  HikeDetailScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.
//

import SwiftUI

struct HikeDetailScreen: View {

    let hike: Hike
    @State private var zoomed: Bool = false

    var body: some View {
        VStack {
            Image(hike.photo)
                .resizable()
                .aspectRatio(contentMode: zoomed ? .fill : .fit)
                .onTapGesture {
                    withAnimation {
                        zoomed.toggle()
                    }
                }
            Text(hike.name)
                .font(.title)
            Text("\(hike.miles.formatted()) miles")
            Spacer()
        }.navigationTitle(hike.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        HikeDetailScreen(
            hike: Hike(name: "Event 1", photo: "event_2", miles: 2)
        )
    }
}
