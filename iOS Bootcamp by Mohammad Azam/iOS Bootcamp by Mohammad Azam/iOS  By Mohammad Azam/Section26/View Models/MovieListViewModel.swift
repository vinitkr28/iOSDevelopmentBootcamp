//
//  MovieListViewModel.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation

class MovieListViewModel {

    @Published private(set) var movies: [Movie] = []
    private var cancellables: Set<AnyCancellable> = []
    @Published var loadingCompleted: Bool = false

    private var searchSubject = CurrentValueSubject<String, Never>("")

    private let httpClient: HTTPClient

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
        setupSearchPublisher()
    }

    private func setupSearchPublisher() {
        // Batman
        searchSubject
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
            .sink { [weak self] searchText in
            self?.loadMovies(search: searchText)
        }.store(in: &cancellables)
    }
    
    func setSearchText(_ searchText: String) {
        searchSubject.send(searchText)
    }

    func loadMovies(search: String) {
        httpClient.fetchMovies(search: search)
            .sink { [weak self] completion in
                switch completion {
                case .finished:
                    print("finished")
                    self?.loadingCompleted = true
                case .failure(let error):
                    print(error)
                }

            } receiveValue: { [weak self] movies in
                self?.movies = movies
            }.store(in: &cancellables)
    }
}
