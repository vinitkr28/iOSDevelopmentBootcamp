//
//  SectionsScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import CoreData
import SwiftData
import SwiftUI

// MARK: - Grouping

/// A themed group of course sections shown as one list section.
private struct SectionGroup: Identifiable {
    let title: String
    let icon: String
    let color: Color
    let ids: ClosedRange<Int>

    var id: String { title }

    static let all: [SectionGroup] = [
        SectionGroup(title: "Getting Started", icon: "sparkles", color: .orange, ids: 1...10),
        SectionGroup(title: "SwiftUI Apps", icon: "iphone", color: .blue, ids: 11...20),
        SectionGroup(title: "Combine", icon: "arrow.triangle.merge", color: .purple, ids: 21...28),
        SectionGroup(title: "Core Data", icon: "externaldrive.fill", color: .green, ids: 29...38),
        SectionGroup(title: "SwiftData", icon: "cylinder.split.1x2.fill", color: .pink, ids: 39...49),
        SectionGroup(title: "MapKit", icon: "map.fill", color: .teal, ids: 50...57),
        SectionGroup(title: "More", icon: "ellipsis.circle.fill", color: .gray, ids: 59...Int.max),
    ]
}

// MARK: - Screen

struct SectionsScreen: View {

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

    /// Visible sections: folded rows removed, merged rows renamed, and
    /// placeholder entries (no name yet) left out.
    private var visibleSections: [Section] {
        sections.compactMap { section in
            guard !Self.hiddenTitles.contains(section.title),
                !section.name.isEmpty
            else { return nil }
            guard let newTitle = Self.renamedTitles[section.title] else {
                return section
            }
            return Section(
                id: section.id,
                title: newTitle,
                name: section.name,
                description: section.description,
                subSections: section.subSections
            )
        }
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
            ForEach(SectionGroup.all) { group in
                let items = visibleSections.filter { group.ids.contains($0.id) }
                if !items.isEmpty {
                    SwiftUI.Section {
                        ForEach(items) { section in
                            NavigationLink(value: section) {
                                SectionRowView(section: section, color: group.color)
                            }
                        }
                    } header: {
                        Label(group.title, systemImage: group.icon)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(group.color)
                            .textCase(nil)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        // Remove the extra gap between the navigation title and the first row
        .contentMargins(.top, 0, for: .scrollContent)
        .navigationTitle(title)
        .navigationDestination(for: Section.self) { section in
            destination(for: section)
        }
    }

    // MARK: Destinations

    @ViewBuilder
    private func destination(for section: Section) -> some View {
        switch section.title {
        case "09.":
            GettingStartedScreen(section: section)
        case "10.":
            HilkesScreen(section: section)
        case "11.":
            StateAndBindingScreen(section: section)
        case "12.":
            // Section12aWeatherScreen(section: section)
            Section12bWeatherScreen(section: section)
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
                .onAppear(perform: seedTagsIfNeeded)
                .environment(
                    \.managedObjectContext,
                    CoreDataProviderSection31.shared.context
                )
        case "39.":
            Section39ContentView(section: section)
                .modelContainer(for: [Section39Movie.self])
        case "41.":
            S41ContentView(section: section)
        case "42.":
            S42ContentView(section: section)
        case "43.":
            S43ContentView(section: section)
        case "44.":
            S44ContentView(section: section)
        default:
            SectionNotFoundView(section: section)
        }
    }

    /// Seeds the common tags once, the first time the budget screen appears.
    private func seedTagsIfNeeded() {
        let key = "hasSeedData"
        guard !UserDefaults.standard.bool(forKey: key) else { return }
        do {
            try tagSeeder.seed(TagSeeder.commonTags)
            UserDefaults.standard.set(true, forKey: key)
        } catch {
            print(error)
        }
    }
}

#Preview {
    NavigationStack {
        SectionsScreen(title: "Sections")
    }
}
