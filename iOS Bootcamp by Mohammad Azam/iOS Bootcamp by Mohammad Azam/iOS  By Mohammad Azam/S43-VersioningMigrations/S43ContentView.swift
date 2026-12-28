//
//  Section39ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftUI
import SwiftData

struct S43ContentView: View {

    let section: Section
    
    let container: ModelContainer
    
    init(section: Section) {
        self.section = section
        
        do {
            container = try ModelContainer(
                for: Schema([S43Movie.self]),
                migrationPlan: MoviesMigrationPlan.self,
                configurations: ModelConfiguration(for: S43Movie.self)
            )
        } catch {
            fatalError("Could not initialize the container.")
        }
    }

    var body: some View {
        S43MovieListScreen()
//            .modelContainer(for: [S43Movie.self])
            .modelContainer(container)
    }
}

//#Preview {
//    NavigationStack {
//        S43ContentView(section: sections.first { $0.id == 39 }!)
//    }
//}
