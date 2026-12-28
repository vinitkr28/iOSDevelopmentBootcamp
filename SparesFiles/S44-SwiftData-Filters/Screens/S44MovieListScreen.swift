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
    
    private var isFiltering: Bool {
        if case .none = filterOption { return false }
        return true
    }
    
    private func saveActor() {
        let actor = S44Actor(name: actorName)
        context.insert(actor)
        actorName = ""
        self.activeSheet = nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            HStack(alignment: .center) {
                S44SectionHeader(title: "Movies", systemImage: "film.stack.fill")
                    .font(.headline)
                Spacer()
                if isFiltering {
                    Button {
                        filterOption = .none
                    } label: {
                        Label("Clear", systemImage: "xmark.circle.fill")
                    }
                    .buttonStyle(.bordered)
                    .tint(.red)
                    .controlSize(.small)
                }
                Button {
                    activeSheet = .showFilter
                } label: {
                    Label(
                        "Filter",
                        systemImage: isFiltering
                            ? "line.3.horizontal.decrease.circle.fill"
                            : "line.3.horizontal.decrease.circle"
                    )
                }
                .buttonStyle(.borderedProminent)
                .tint(S44Theme.accent)
                .controlSize(.small)
            }
            .padding(.horizontal)
            S44MovieListView(filterOption: filterOption)
            
            S44SectionHeader(title: "Actors", systemImage: "person.2.fill")
                .font(.headline)
                .padding(.horizontal)
            S44ActorListView(actors: actors)
            
        }
        .padding(.top, 8)
        .background(S44Background())
        .tint(S44Theme.accent)
        .navigationTitle("Movie Hub")
        .toolbar {
            
            ToolbarItem(
                placement: .topBarLeading,
                content: {
                    Button(
                        action: {
                            activeSheet = .addActor
                        },
                        label: {
                            Label("Add Actor", systemImage: "person.badge.plus")
                        }
                    )
                }
            )
            
            ToolbarItem(
                placement: .topBarTrailing,
                content: {
                    Button(
                        action: {
                            activeSheet = .addMovie
                        },
                        label: {
                            Label("Add Movie", systemImage: "plus.circle.fill")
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
                VStack(spacing: 18) {
                    S44Avatar(
                        name: actorName.isEmptyOrWhitespace ? "?" : actorName,
                        size: 76
                    )
                    Text("Add Actor").font(.title2.bold())
                    TextField("Actor name", text: $actorName)
                        .textFieldStyle(.roundedBorder)
                    Button("Save") {
                        saveActor()
                    }
                    .buttonStyle(S44GradientButtonStyle())
                }
                .padding(24)
                .frame(maxHeight: .infinity, alignment: .top)
                .background(S44Background())
                .presentationDetents([.fraction(0.45)])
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
