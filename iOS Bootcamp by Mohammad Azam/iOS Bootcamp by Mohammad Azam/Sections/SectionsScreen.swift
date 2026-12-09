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

        // Sections 16 and 17 are folded into a single "Section 15, 16, 17" row.
        let listSection =
            sections
            .filter { $0.title != "16." && $0.title != "17." }
            .map { section in
                guard section.title == "15." else { return section }
                return Section(
                    id: section.id,
                    title: "15, 16, 17.",
                    name: section.name,
                    description: section.description,
                    subSections: section.subSections
                )
            }
            .filter { $0.title != "19." && $0.title != "20." }
            .map { section in
                guard section.title == "18." else { return section }
                return Section(
                    id: section.id,
                    title: "18, 19, 20.",
                    name: section.name,
                    description: section.description,
                    subSections: section.subSections
                )
            }

        List(listSection) { section in
            NavigationLink(value: section) {
                HStack {
                    Text(section.title)
                        .fontWeight(.semibold)
//                    Text(" ")
                    Text(section.name)
                }
            }

        }.navigationTitle(title)
            .navigationDestination(for: Section.self) { section in
                switch section.title {
                case "09.":
                    GettingStartedScreen(section: section)

                case "10.":
                    HilkesScreen(section: section)

                case "11.":
                    StateAndBindingScreen(section: section)

                case "12.":
                    //Section12aWeatherScreen(section: section)
                    Section12bWeatherScreen(section: section)

                // case "13.":
                case "14.":
                    FormValidationScreen(title: section.name, section: section)
                case "15, 16, 17.":
                    HelloCoffeeApp(section: section)
                case "18, 19, 20.":
                    BudgetAppScreen(section: section)
                //                case "19.":
                //                case "20.":
                //                case "21.":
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
