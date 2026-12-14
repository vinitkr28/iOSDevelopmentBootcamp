//
//  MoviesSwiftUIApp.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 14/12/26.
//

import Combine
import SwiftUI

struct MoviesSwiftUIScreen2: View {

    @State private var movies: [Movie] = []
    @State private var search: String = ""

    // It uses HTTPClient from Section26, because there is no change.
    private let httpClient: HTTPClient

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }

    // Debounced by .task(id:), which cancels the previous task when `search` changes.
    private func loadMovies(search: String) async {
        do {
            try await Task.sleep(for: .milliseconds(500))
            for try await result in httpClient.fetchMovies(search: search).values {
                movies = result
            }
        } catch is CancellationError {
            // A newer search replaced this one.
        } catch {
            print(error.localizedDescription)
        }
    }

    var body: some View {
        List(movies) { movie in
            HStack {
                AsyncImage(url: movie.poster) { image in
                    image.resizable()
                        .aspectRatio(contentMode: .fit).frame(
                            width: 75,
                            height: 75
                        )
                } placeholder: {
                    ProgressView()
                }
                Text(movie.title)
            }
        }
        .searchable(
            text: $search,
            placement: .navigationBarDrawer(displayMode: .always)
        )
        .task(id: search) {
            await loadMovies(search: search)
        }
    }
}

#Preview {
    NavigationStack {
        MoviesSwiftUIScreen(httpClient: HTTPClient())
    }
}
