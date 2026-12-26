//
//  41MovieSelectionView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 26/12/26.
//

import SwiftData
import SwiftUI

struct S41MovieSelectionView: View {
    
    @Query(sort: \S41Movie.title, order: .forward) private var movies: [S41Movie]

    @Binding var selectedMovies: Set<S41Movie>

    var body: some View {
        List(movies) { movie in
            HStack {
                Image(
                    systemName: selectedMovies.contains(movie)
                        ? "checkmark.square" : "square"
                )
                .onTapGesture {
                    if !selectedMovies.contains(movie) {
                        selectedMovies.insert(movie)
                    } else {
                        selectedMovies.remove(movie)
                    }
                }
                Text(movie.title)
            }
        }
        .onChange(of: selectedMovies) {
            print("selectedMovies(\(selectedMovies.count)): \(selectedMovies.map(\.title))")
            print("Movies(\(movies.count)): \(movies.map(\.title))")
        }
        .overlay {
            // Without this, an empty store renders as a blank screen.
            if movies.isEmpty {
                ContentUnavailableView(
                    "No Movies",
                    systemImage: "film",
                    description: Text("Add a movie from the movie list first.")
                )
            }
        }
    }
}

struct S41MovieSelectionContainerView: View {

    @State private var selectedMovies: Set<S41Movie> = []

    var body: some View {
        S41MovieSelectionView(selectedMovies: $selectedMovies)
    }
}

#Preview {
    // @Query needs a model container in the environment, so provide an
    // in-memory one and seed it with some movies.
    let container = try! ModelContainer(
        for: S41Movie.self,
        S41Actor.self,
        S41Review.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let _ = {
        container.mainContext.insert(S41Movie(title: "Hera Pheri", year: 2000))
        container.mainContext.insert(
            S41Movie(title: "Phir Hera Pheri", year: 2006)
        )
        container.mainContext.insert(S41Movie(title: "Welcome", year: 2007))
    }()
    S41MovieSelectionContainerView()
        .modelContainer(container)
}
