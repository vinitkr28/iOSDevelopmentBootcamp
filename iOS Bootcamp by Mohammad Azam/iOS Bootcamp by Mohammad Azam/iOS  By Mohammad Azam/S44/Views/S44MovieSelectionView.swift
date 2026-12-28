//

//
//  Created by Vinit Kumar on 26/12/26.
//

import SwiftData
import SwiftUI

struct S44MovieSelectionView: View {
    
    @Query(sort: \S44Movie.title, order: .forward) private var movies: [S44Movie]

    @Binding var selectedMovies: Set<S44Movie>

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

struct S44MovieSelectionContainerView: View {

    @State private var selectedMovies: Set<S44Movie> = []

    var body: some View {
        S44MovieSelectionView(selectedMovies: $selectedMovies)
    }
}

#Preview {
    // @Query needs a model container in the environment, so provide an
    // in-memory one and seed it with some movies.
    let container = try! ModelContainer(
        for: S44Movie.self,
        S44Actor.self,
        S44Review.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    let _ = {
        container.mainContext.insert(S44Movie(title: "Hera Pheri", year: 2000, genre: .comedy))
        container.mainContext.insert(
            S44Movie(title: "Phir Hera Pheri", year: 2006, genre: .comedy)
        )
        container.mainContext.insert(S44Movie(title: "Welcome", year: 2007, genre: .comedy))
    }()
    S44MovieSelectionContainerView()
        .modelContainer(container)
}
