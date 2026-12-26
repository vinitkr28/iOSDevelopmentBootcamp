//
//  MovieListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S42MovieListView: View {
    
//    let movies: [S42Movie]
    @Query private var movies: [S42Movie]
    
    let filterOption: FilterOption

    init(filterOption: FilterOption = .none) {
        self.filterOption = filterOption
        
        switch self.filterOption {
        case .title(let movieTitle):
            _movies = Query(filter: #Predicate<S42Movie>{ $0.title.contains(movieTitle) })
//            _movies = Query(filter: #Predicate<S42Movie>{ $0.title?.lowercased().contains(movieTitle.lowercase()) })
//            _movies = Query(filter: #Predicate<S42Movie>{ $0.title.localizedStandardContains(movieTitle) })
//        case .reviewsCount(let numberOfReviews):
//            _movies = Query(filter: #Predicate{ $0.reviewsCount >= numberOfReviews })
        case .reviewsCount(let numberOfReviews):
            if let numberOfReviews {
                // reviewsCount is @Transient, so the predicate must use the stored relationship
                _movies = Query(filter: #Predicate<S42Movie> { $0.reviews.count >= numberOfReviews })
//                _movies = Query(filter: #Predicate<S42Movie> { $0.reviewsCount >= numberOfReviews })//throwing error because Predicate is not working on Transient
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
                            Text("No. of reviews: \(movie.reviewsCount)").font(.caption2)
                            Text("No. of actors: \(movie.actorsCount)").font(.caption2)
                        }
                        Spacer()
                        Text(movie.year.description)
                    }
                }
            }.onDelete(perform: deleteMovie)
        }.navigationDestination(for: S42Movie.self) { movie in
            S42MovieDetailScreen(movie: movie)
        }
    }
}

#Preview {
    S42MovieListView(filterOption: .none).modelContainer(for: [S42Movie.self])
}
