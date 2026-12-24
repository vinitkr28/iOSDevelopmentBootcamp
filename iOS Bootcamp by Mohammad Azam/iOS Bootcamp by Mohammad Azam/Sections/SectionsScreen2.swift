//
//  SectionsScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import CoreData
import SwiftData
import SwiftUI

struct SectionsScreen2: View {

    let title: String

    let tagSeeder: TagSeeder
    let provider: CoreDataProviderSection31

    /// Titles hidden from the list because they are folded into another row
    /// (16/17 into "15, 16, 17.", 19/20 into "18, 19, 20.") or not shown yet.
    private static let hiddenTitles: Set<String> = [
        "16.", "17.", "19.", "20.", "21.", "22.", "23.", "24.", "25.", "32.",
        "33.", "34.",
    ]

    /// Titles that are renamed to represent a group of sections.
    private static let renamedTitles: [String: String] = [
        "15.": "15, 16, 17.",
        "18.": "18, 19, 20.",
        "31.": "31, 32, 33, 34.",
    ]

    private var listSection: [Section] {
        var result: [Section] = []
        for section in sections where !Self.hiddenTitles.contains(section.title)
        {
            if let newTitle = Self.renamedTitles[section.title] {
                result.append(
                    Section(
                        id: section.id,
                        title: newTitle,
                        name: section.name,
                        description: section.description,
                        subSections: section.subSections
                    )
                )
            } else {
                result.append(section)
            }
        }
        return result
    }

    init(title: String) {
        self.title = title
        // Reuse the shared provider; creating a second one loads the model again
        // and makes entity lookups ambiguous.
        self.provider = CoreDataProviderSection31.shared
        self.tagSeeder = TagSeeder(context: provider.context)

    }

    var body: some View {
        List {
            SwiftUI.Section("Section 1") {
                ForEach(listSection.filter { (1...10).contains($0.id) }) {
                    section in
                    NavigationLink(value: section) {
                        HStack {
                            Text(section.title)
                                .fontWeight(.semibold)
                            Text(section.name)
                        }
                    }
                }
            }

            SwiftUI.Section("Section 2") {
                ForEach(listSection.filter { (11...20).contains($0.id) }) {
                    section in
                    NavigationLink(value: section) {
                        HStack {
                            Text(section.title)
                                .fontWeight(.semibold)
                            Text(section.name)
                        }
                    }
                }
            }

            SwiftUI.Section("Section 3") {
                ForEach(listSection.filter { (21...38).contains($0.id) }) {
                    section in
                    NavigationLink(value: section) {
                        HStack {
                            Text(section.title)
                                .fontWeight(.semibold)
                            Text(section.name)
                        }
                    }
                }
            }
            
            SwiftUI.Section("SwiftData") {
                ForEach(listSection.filter { (39...41).contains($0.id) }) {
                    section in
                    NavigationLink(value: section) {
                        HStack {
                            Text(section.title)
                                .fontWeight(.semibold)
                            Text(section.name)
                        }
                    }
                }
            }

            SwiftUI.Section("Section 4") {
                ForEach(
                    listSection.filter {
                        (42...(listSection.count)).contains($0.id)
                    }
                ) { section in
                    NavigationLink(value: section) {
                        HStack {
                            Text(section.title)
                                .fontWeight(.semibold)
                            Text(section.name)
                        }
                    }
                }
            }
            
            
        }
        // Remove the extra gap between the navigation title and the first row
        .contentMargins(.top, 0, for: .scrollContent)
        .navigationTitle(title)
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
            case "26.":
                MovieViewControllerRepresentable()
            case "27.":
                MoviesSwiftUIScreen(httpClient: HTTPClient())
            case "31, 32, 33, 34.":
                // Section 31 uses its own Core Data model, so inject its context here
                BudgetListScreen(section: section)
                    .onAppear {
                        let hasSeededData = UserDefaults.standard.bool(
                            forKey: "hasSeedData"
                        )
                        if !hasSeededData {
                            do {
                                try tagSeeder.seed(TagSeeder.commonTags)
                                UserDefaults.standard.set(
                                    true,
                                    forKey: "hasSeedData"
                                )
                            } catch {
                                print(error)
                            }
                        }

                    }
                    //                        .task {}
                    .environment(
                        \.managedObjectContext,
                        CoreDataProviderSection31.shared.context
                    )
            case "39.":
                Section39ContentView(section: section).modelContainer(for: [
                    Section39Movie.self
                ])
            case "41.":
                S41ContentView(section: section)
            default:
                VStack(spacing: 12) {
                    // Centered, bold "Not Found" header
                    Text("- Not Found - ")
                        .fontWeight(.bold)
                        .multilineTextAlignment(.leading)
                    Text("\(section.title) \(section.name)")
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    Text(section.description)
                        .multilineTextAlignment(.center)

                    // Sub-sections listed point by point
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(section.subSections, id: \.self) { subSec in
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Text("•")
                                Text(subSec)
                            }
                        }
                    }
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            }
        }

    }

    private var listSectionA: [Section] {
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
        return listSection
    }
}

#Preview {
    NavigationStack {
        SectionsScreen2(title: "Sections", )
    }
}
