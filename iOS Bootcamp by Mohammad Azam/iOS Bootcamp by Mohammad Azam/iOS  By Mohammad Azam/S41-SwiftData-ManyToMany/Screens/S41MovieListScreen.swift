//
//  MovieListScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S41MovieListScreen: View {

    @Environment(\.modelContext) private var context

    @Query(sort: \S41Movie.title, order: .forward) private var movies:
        [S41Movie]
    @Query(sort: \S41Actor.name, order: .forward) private var actors: [S41Actor]

    @State private var isAddMoviePresented: Bool = false
    @State private var isActorPresented: Bool = false
    @State private var actorName: String = ""

    private func saveActor() {
        let actor = S41Actor(name: actorName)
        context.insert(actor)
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text("Movies").font(.headline)
            S41MovieListView(movies: movies)
            
            Text("Actors").font(.headline)
            S41ActorListView(actors: actors)
            
        }
        .padding()
        .toolbar {
            ToolbarItem(
                placement: .topBarLeading,
                content: {
                    Button(
                        "Add Actor",
                        action: {
                            isActorPresented = true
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
                            isAddMoviePresented = true
                        }
                    )
                }
            )
        }
//        .navigationTitle("Movies")
        .sheet(
            isPresented: $isAddMoviePresented,
            content: {
                NavigationStack {
                    S41AddMovieScreen()
                }
            }
        )
        .sheet(
            isPresented: $isActorPresented,
            content: {
                NavigationStack {
                    Text("Add Actor")
                        .font(.largeTitle)
                    //                            .presentationDetents([.medium])
                    //                            .presentationDetents([.fraction(0.25)])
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
    }
}

#Preview {
    NavigationStack {
        S41MovieListScreen().modelContainer(for: [
            S41Movie.self, S41Review.self, S41Actor.self,
        ])
    }
}
