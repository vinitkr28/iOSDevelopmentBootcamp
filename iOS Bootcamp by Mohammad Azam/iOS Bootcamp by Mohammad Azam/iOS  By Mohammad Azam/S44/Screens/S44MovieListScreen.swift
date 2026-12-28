//
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

enum SheetsS44: Identifiable {
    case addMovie
    case addActor
    case showFilter
    
    var id: Int {
        hashValue
    }
}

// Section 44: SwiftData: Presisting Genre and Performing Filters Based by Genre
// 236. Filtering Movies and Presisting State of the Filters
struct FilterSelectionConfig {
    var movieTitle: String = ""
    var numberOfReviews: Int?
    var numberOfActors: Int?
    var genre: Genre = .action
    var filter: FilterOptionS44 = .none
}

struct S44MovieListScreen: View {

    @Environment(\.modelContext) private var context
     
    @Query(sort: \S44Movie.title, order: .forward) private var movies: [S44Movie]
    @Query(sort: \S44Actor.name, order: .forward) private var actors: [S44Actor]


    @State private var actorName: String = ""
    @State private var activeSheet: SheetsS44?
    
//    @State private var filterDelectionConfig = FilterSelectionConfig()
    @State private var filterOption: FilterOptionS44 = .none
    
    
    private func saveActor() {
        let actor = S44Actor(name: actorName)
        context.insert(actor)
        actorName = ""
        self.activeSheet = nil
    }

    var body: some View {
        VStack(alignment: .leading) {
            
            HStack(alignment: .firstTextBaseline) {
                Text("Movies").font(.headline)
                Spacer()
                Button("Filter") {
                    activeSheet = .showFilter
                }
            }
            S44MovieListView(filterOption: filterOption)
            
            Text("Actors").font(.headline)
            S44ActorListView(actors: actors)
            
        }
        .padding()
        .toolbar {
            
            ToolbarItem(
                placement: .topBarLeading,
                content: {
                    Button(
                        "Add Actor",
                        action: {
                            activeSheet = .addActor
                        }
                    )
                }
            )
            
            ToolbarItem(
                placement: .topBarTrailing,
                content: {
                    Button(
                        "Add Movie",
                        action: {
                            activeSheet = .addMovie
                        }
                    )
                }
            )
            
        }
        .sheet(item: $activeSheet, content: { activeSheet in
            switch activeSheet {
            case .addMovie:
                NavigationStack {
                    S44AddMovieScreen()
                }
            case .addActor:
                Text("Add Actor").font(.largeTitle)
                TextField("Actor name", text: $actorName)
                    .textFieldStyle(.roundedBorder)
                    .presentationDetents([.fraction(0.25)])
                    .padding()
                Button("Save") {
                    saveActor()
                }
            case .showFilter:
                NavigationStack{
                    S44FilterSelectionScreen(filterOption: $filterOption)
//                    S44FilterSelectionScreen(FilterSelectionConfig: $filterDelectionConfig)
                }
            }
            
        })
    }
}

#Preview {
    NavigationStack {
        S44MovieListScreen().modelContainer(for: [S44Movie.self, S44Review.self, S44Actor.self,], inMemory: true)
    }
}
