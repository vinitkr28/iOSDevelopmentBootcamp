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

                //                case "Section 13":
                case "Section 14":
                    FormValidationScreen(title: section.name, section: section)
                case "Section 15":
                    HelloCoffeeApp(section: section)
                //                case "Section 16":
                //                case "Section 17":
                //                case "Section 18":
                //                case "Section 19":
                default: Text("Not Found - \(section.title)")

                }
            }

    }
}

#Preview {
    NavigationStack {
        SectionsScreen(title: "Sections")
    }
}
