//
//  42MovieSelectionView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 26/12/26.
//

import SwiftData
import SwiftUI

struct S42MovieSelectionView: View {
    
    @Query(sort: \S42Movie.title, order: .forward) private var movies: [S42Movie]

    @Binding var selectedMovies: Set<S42Movie>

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

struct S42MovieSelectionContainerView: View {

    @State private var selectedMovies: Set<S42Movie> = []

    var body: some View {
        S42MovieSelectionView(selectedMovies: $selectedMovies)
    }
}

#Preview {
    // @Query needs a model container in the environment, so provide an
    // in-memory one and seed it with some movies.
    let container = try! ModelContainer(
        for: S42Movie.self,
        S42Actor.self,
        S42Review.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let _ = {
        container.mainContext.insert(S42Movie(title: "Hera Pheri", year: 2000))
        container.mainContext.insert(
            S42Movie(title: "Phir Hera Pheri", year: 2006)
        )
        container.mainContext.insert(S42Movie(title: "Welcome", year: 2007))
    }()
    S42MovieSelectionContainerView()
        .modelContainer(container)
}
