//
//  MovieListScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S41MovieListScreen: View {

    @Query(sort: \S41Movie.title, order: .forward) private var movies: [S41Movie]

    @State private var isAddMoviePresented: Bool = false

    var body: some View {
        S41MovieListView(movies: movies)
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
                    S41AddMovieScreen()
                }
            }
        )
    }
}

#Preview {
    NavigationStack {
        MovieListScreen().modelContainer(for: [S41Movie.self])
    }
}
