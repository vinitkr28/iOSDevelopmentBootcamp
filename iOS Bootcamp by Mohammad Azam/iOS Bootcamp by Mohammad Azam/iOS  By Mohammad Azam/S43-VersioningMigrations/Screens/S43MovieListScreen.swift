/*
 
 - Created on 24/12/2026.
 -
 
 */

import SwiftData
import SwiftUI

enum SheetsS43: Identifiable {
    case addMovie
    case addActor
    case showFilter
    
    var id: Int {
        hashValue
    }
}

struct S43MovieListScreen: View {

    @Environment(\.modelContext) private var context

    /*
    @Query(filter: #Predicate<S43Movie> { $0.title.contains("Golmaal") }) private var movies: [S43Movie]
    @Query(filter: #Predicate<S43Movie> { $0.year > 2023 }) private var movies: [S43Movie]
    @Query(filter: #Predicate<S43Movie> { $0.actors > 1 }) private var movies: [S43Movie] // movies having multiple actors
    */
     
    @Query(sort: \S43Movie.title, order: .forward) private var movies: [S43Movie]
    @Query(sort: \S43Actor.name, order: .forward) private var actors: [S43Actor]

//    @State private var isAddMoviePresented: Bool = false
//    @State private var isActorPresented: Bool = false
    @State private var actorName: String = ""
    
    @State private var filterOption: FilterOptionS43 = .none
    
    @State private var activeSheet: SheetsS43?

    private func saveActor() {
        let actor = S43Actor(name: actorName)
        context.insert(actor)
        actorName = ""
        // Close only the sheet; `dismiss()` here would dismiss this screen itself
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
//            S43MovieListView()
            S43MovieListView(filterOption: filterOption)
            
            Text("Actors").font(.headline)
            S43ActorListView(actors: actors)
            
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
//                            isActorPresented = true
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
//                            isAddMoviePresented = true
                        }
                    )
                }
            )
            
        }
        .sheet(item: $activeSheet, content: { activeSheet in
            switch activeSheet {
            case .addMovie:
                NavigationStack {
                    S43AddMovieScreen()
                }
            case .addActor:
                Text("Add Actor").font(.largeTitle)
                TextField("Actor name", text: $actorName)
                    .textFieldStyle(.roundedBorder)
                    .presentationDetents([.fraction(0.25)])
                    .padding()
                Button("Save") {
//                    isActorPresented = false
                    saveActor()
                }
            case .showFilter:
//                Text("Show Filter Screen")
                NavigationStack{
                    S43FilterSelectionScreen(filterOption: $filterOption)
                }
            }
            
        })
    }
}

#Preview {
    NavigationStack {
        S43MovieListScreen().modelContainer(for: [S43Movie.self, S43Review.self, S43Actor.self,])
    }
}
