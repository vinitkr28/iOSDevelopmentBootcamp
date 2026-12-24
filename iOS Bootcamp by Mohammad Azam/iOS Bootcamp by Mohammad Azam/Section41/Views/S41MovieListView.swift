//
//  MovieListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S41MovieListView: View {

    let movies: [S41Movie]
    @Environment(\.modelContext) private var context

    private func deleteMovie(indexSet: IndexSet) {
        indexSet.forEach { index in
            let movie = movies[index]
            context.delete(movie)

            do {
                try context.save()
            } catch {
                print(error)
            }
        }
    }

    var body: some View {
        List {
            ForEach(movies) { movie in
                NavigationLink(value: movie) {
                    HStack {
                        Text(movie.title)
                        Spacer()
                        Text(movie.year.description)
                    }
                }
            }.onDelete(perform: deleteMovie)
        }.navigationDestination(for: S41Movie.self) { movie in
            S41MovieDetailScreen(movie: movie)
        }
    }
}

#Preview {
    S41MovieListView(movies: []).modelContainer(for: [S41Movie.self])
}
