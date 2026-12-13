//
//  CombingMultipleNetwork.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//


/*
 https://www.omdbapi.com?s=\(searchTerm)&page=2&apiKey=77b6a155
 Email: v4victor4u@gmail.com
 apiKey=77b6a155
 */

import Combine
import Foundation
import Playgrounds
import UIKit

#Playground {
    struct MovieResponse: Decodable {
        let Search: [Movie]
    }

    struct Movie: Decodable {
        let title: String

        private enum CodingKeys: String, CodingKey {
            case title = "Title"
        }
    }

    func fetchMoview(_ searchTerm: String) -> AnyPublisher<
        MovieResponse, Error
    > {
        let url = URL(
            string:
                "https://www.omdbapi.com?s=\(searchTerm)&page=2&apiKey=77b6a155"
        )!

        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: MovieResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    var cancellables: Set<AnyCancellable> = []
    
//    Publishers.Merge( , )
    
    let movies = Publishers.CombineLatest(fetchMoview("Batman"), fetchMoview("Spiderman"))
    movies.sink{_ in
    } receiveValue: { value1, value2 in
        print(value1.Search)
        print(value2.Search)
    }.store(in: &cancellables)
    
    
    // Keep the playground (and cancellableS/client) alive long enough
    try await Task.sleep(for: .seconds(3))
    _ = movies
}
