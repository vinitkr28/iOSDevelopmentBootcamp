/*
 
 - Created on 24/12/2026.
 -
 
 */

import SwiftData
import SwiftUI

enum Sheets: Identifiable {
    case addMovie
    case addActor
    case showFilter
    
    var id: Int {
        hashValue
    }
}

struct S42MovieListScreen: View {

    @Environment(\.modelContext) private var context

    /*
    @Query(filter: #Predicate<S42Movie> { $0.title.contains("Golmaal") }) private var movies: [S42Movie]
    @Query(filter: #Predicate<S42Movie> { $0.year > 2023 }) private var movies: [S42Movie]
    @Query(filter: #Predicate<S42Movie> { $0.actors > 1 }) private var movies: [S42Movie] // movies having multiple actors
    */
     
    @Query(sort: \S42Movie.title, order: .forward) private var movies: [S42Movie]
    @Query(sort: \S42Actor.name, order: .forward) private var actors: [S42Actor]

//    @State private var isAddMoviePresented: Bool = false
//    @State private var isActorPresented: Bool = false
    @State private var actorName: String = ""
    
    @State private var filterOption: FilterOption = .none
    
    @State private var activeSheet: Sheets?

    private func saveActor() {
        let actor = S42Actor(name: actorName)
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
//            S42MovieListView()
            S42MovieListView(filterOption: filterOption)
            
            Text("Actors").font(.headline)
            S42ActorListView(actors: actors)
            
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
                    S42AddMovieScreen()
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
                    S42FilterSelectionScreen(filterOption: $filterOption)
                }
            }
            
        })
        /*
        .sheet(
            isPresented: $isAddMoviePresented,
            content: {
                NavigationStack {
                    S42AddMovieScreen()
                }
            }
        )
        .sheet(
            isPresented: $isActorPresented,
            content: {
                NavigationStack {
                    Text("Add Actor").font(.largeTitle)
                    TextField("Actor name", text: $actorName)
                        .textFieldStyle(.roundedBorder)
                        .presentationDetents([.fraction(0.25)])
                        .padding()

                    Button("Save") {
                        isActorPresented = false
                        saveActor()
                    }
                }
            }
        )
        */
    }
}

#Preview {
    NavigationStack {
        S42MovieListScreen().modelContainer(for: [S42Movie.self, S42Review.self, S42Actor.self,])
    }
}
