//
//  SectionsScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

struct SectionsScreen: View {
    let title: String

    var body: some View {

        List(sections) { section in
            NavigationLink(value: section) {
                HStack {
                    Text(section.title)
                        .fontWeight(.semibold)
                    Text("-")
                    Text(section.name)
                }
            }

        }.navigationTitle(title)
            .navigationDestination(for: Section.self) { section in
                switch section.title {
                case "Section 09":
                    GettingStartedScreen(section: section)

                case "Section 10":
                    HilkesScreen(section: section)

                case "Section 11":
                    StateAndBindingScreen(section: section)

                case "Section 12":
//                    Section12aWeatherScreen(section: section)
                    Section12bWeatherScreen(section: section)
                default: Text("Not Found - \(section.title)")

                }
            }

    }
}

#Preview {
    SectionsScreen(title: "")
}
