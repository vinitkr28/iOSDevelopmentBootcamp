//
//  HTTPClient.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

// In the Identifier and Type -> Target Membership => include iOS Bootcamp by Mohammad Azam E2EUITests

import Combine
import Foundation

enum Section26NetworkError: Error {
    case badUrl
}

class HTTPClient {

    func fetchMovies(search: String) -> AnyPublisher<[Movie], Error> {
        guard let encodedSearch = search.urlEncoded,
            let url = URL(string:"https://www.omdbapi.com/?s=\(encodedSearch)&page=2&apiKey=77b6a155")
        else {
            return Fail(error: Section26NetworkError.badUrl).eraseToAnyPublisher()
        }

        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: MovieResponse.self, decoder: JSONDecoder())
            .map(\.Search)
//            .breakpointOnError()
//            .breakpoint(receiveOutput: { movies in
//                movies.isEmpty
//                !movies.isEmpty
//            })
            .receive(on: DispatchQueue.main)
            .catch{error -> AnyPublisher<[Movie], Error> in
                return Just([]).setFailureType(to: Error.self).eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
}
