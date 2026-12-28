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
            let isSelected = selectedMovies.contains(movie)
            HStack(spacing: 12) {
                S44GenreIcon(genre: movie.genre, size: 40)

                VStack(alignment: .leading, spacing: 2) {
                    Text(movie.title)
                        .font(.headline)
                    Text("\(movie.genre.title) • \(String(movie.year))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(isSelected ? AnyShapeStyle(movie.genre.gradient) : AnyShapeStyle(.secondary))
            }
            .padding(.vertical, 2)
            .contentShape(Rectangle())
            .onTapGesture {
                if !selectedMovies.contains(movie) {
                    selectedMovies.insert(movie)
                } else {
                    selectedMovies.remove(movie)
                }
            }
            .listRowBackground(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(isSelected ? movie.genre.color.opacity(0.18) : Color(.secondarySystemGroupedBackground))
                    .shadow(color: .black.opacity(0.06), radius: 3, y: 1)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 2)
            )
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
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
        container.mainContext.insert(S44Movie(title: "Welcome", year: 2007, genre: .action))
    }()
    S44MovieSelectionContainerView()
        .background(S44Background())
        .modelContainer(container)
}
