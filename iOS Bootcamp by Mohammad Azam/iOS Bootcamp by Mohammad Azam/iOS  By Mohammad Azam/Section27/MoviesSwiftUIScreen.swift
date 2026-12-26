//
//  MoviesSwiftUIApp.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 14/12/26.
//

import Combine
import SwiftUI

struct MoviesSwiftUIScreen: View {

    @State private var movies: [Movie] = []
        @State private var search: String = ""
        
    // It uses HTTPClient from Section26, because there is no change.
        private let httpClient: HTTPClient
        
        @State private var cancellables: Set<AnyCancellable> = []
        private var searchSubject = CurrentValueSubject<String, Never>("")
        
        init(httpClient: HTTPClient) {
            self.httpClient = httpClient
        }
        
        private func setupSearchPublisher() {
            searchSubject
                .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
                .sink { searchText in
                    loadMovies(search: searchText)
                }.store(in: &cancellables)
        }
        
        private func loadMovies(search: String) {
            httpClient.fetchMovies(search: search)
                .sink { _  in
                    
                } receiveValue: { movies in
                    self.movies = movies
                }.store(in: &cancellables)

        }
        
        var body: some View {
            List(movies) { movie in
                HStack {
                    AsyncImage(url: movie.poster) { image in
                        image.resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 75, height: 75)
                    } placeholder: {
                        ProgressView()
                    }
                    Text(movie.title)
                }
            }
            .onAppear {
                setupSearchPublisher()
            }
            .searchable(text: $search, placement: .navigationBarDrawer(displayMode: .always))
            .onChange(of: search) {
                searchSubject.send(search)
            }
        }
}

#Preview {
    NavigationStack {
        MoviesSwiftUIScreen(httpClient: HTTPClient())
    }
}
