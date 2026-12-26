//
//  MovieListScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct MovieListScreen: View {

//    @Query private var movies: [Section39Movie]
//    @Query(sort: \Section39Movie.title, order: .reverse) private var movies: [Section39Movie]
    @Query(sort: \Section39Movie.title, order: .forward) private var movies: [Section39Movie]

    @State private var isAddMoviePresented: Bool = false

    var body: some View {
        /*
        List(movies) { movie in
            Text(movie.title)
        }
        */
        MovieListView(movies: movies)
        .toolbar {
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
        .navigationTitle("Movies")
        .sheet(
            isPresented: $isAddMoviePresented,
            content: {
                NavigationStack {
                    AddMovieScreen()
                }
            }
        )
    }
}

#Preview {
    NavigationStack {
        MovieListScreen().modelContainer(for: [Section39Movie.self])
    }
}
