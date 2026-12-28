//
//  MovieListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S44MovieListView: View {
    
//    let movies: [S44Movie]
    @Query private var movies: [S44Movie]
    
    let filterOption: FilterOptionS44

    init(filterOption: FilterOptionS44 = .none) {
        self.filterOption = filterOption
        
        switch self.filterOption {
        case .title(let movieTitle):
            _movies = Query(filter: #Predicate<S44Movie>{ $0.title.contains(movieTitle) })
//            _movies = Query(filter: #Predicate<S44Movie>{ $0.title?.lowercased().contains(movieTitle.lowercase()) })
//            _movies = Query(filter: #Predicate<S44Movie>{ $0.title.localizedStandardContains(movieTitle) })
//        case .reviewsCount(let numberOfReviews):
//            _movies = Query(filter: #Predicate{ $0.reviewsCount >= numberOfReviews })
        case .reviewsCount(let numberOfReviews):
            if let numberOfReviews {
                // reviewsCount is @Transient, so the predicate must use the stored relationship
                _movies = Query(filter: #Predicate<S44Movie> { $0.reviews.count >= numberOfReviews })
//                _movies = Query(filter: #Predicate<S44Movie> { $0.reviewsCount >= numberOfReviews })//throwing error because Predicate is not working on Transient
            } else {
                _movies = Query()
            }
        case .actorCount(let numberOfActors):
            if let numberOfActors {
                _movies = Query(filter: #Predicate<S44Movie>{ $0.actors.count >= numberOfActors })
            } else {
                _movies = Query()
            }
        case .genre(let genre):
            if let genre {
//                _movies = Query(filter: #Predicate<S44Movie>{ $0.genreId == genre.id })
                _movies = Query(filter: #Predicate<S44Movie>{ $0.genre == genre })
            } else {
                _movies = Query()
            }
        case .none:
            _movies = Query()
        }
    }
    
    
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
                    HStack(alignment: .firstTextBaseline) {
                        VStack(alignment: .leading) {
                            Text(movie.title)
                            Text(movie.genre.title).font(.caption2)
                            Text("No. of reviews: \(movie.reviewsCount)").font(.caption2)
                            Text("No. of actors: \(movie.actorsCount)").font(.caption2)
                        }
                        Spacer()
                        Text(movie.year.description)
                    }
                }
            }.onDelete(perform: deleteMovie)
        }.navigationDestination(for: S44Movie.self) { movie in
            S44MovieDetailScreen(movie: movie)
        }
    }
}

#Preview {
    S44MovieListView(filterOption: .none).modelContainer(for: [S44Movie.self])
}
