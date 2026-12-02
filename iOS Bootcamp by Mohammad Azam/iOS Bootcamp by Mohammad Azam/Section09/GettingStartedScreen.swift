//
//  GettingStartedScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.
//

import SwiftUI

struct GettingStartedScreen: View {
    let section: Section
    var body: some View {
        VStack(spacing: 20) {
            Image("event_4")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .clipShape(
                    RoundedRectangle(cornerRadius: 25.0, style: .continuous)
                )
            AsyncImage(
                url: URL(
                    string:
                        "https://play-lh.googleusercontent.com/s4Q1Y7k5BrCbM9dXsT619x8QskupDrN8yKDMeVxZkyI6cDB2z-ilC7WslXbspQkh_RDlhp39_Xzdn8g6yTOicA=s0-br30"
                )!
            ) { image in
                image.resizable()
            } placeholder: {
                VStack {
                    Text("Downloading ...")
                    ProgressView("Loading")
                }
            }

            Text("Vinit !!!!")
                .font(.title3)
                .padding([.top, .bottom], 20)
            Text("Second Line")
                .fontWeight(.heavy)
            HStack {
                Text("Left").foregroundColor(.green)
                Text("Right").foregroundColor(.cyan)
            }
        }.foregroundStyle(.orange)
    }
}

#Preview {
    GettingStartedScreen(
        section: Section(
            id: 9,
            title: "Section 09",
            name: "Getting Started",
            description: ""
        )
    )
}
