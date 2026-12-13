//
//  NetworkingRequestWithCombine.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import UIKit

/*

 //https://jsonplaceholder.typicode.com/posts

 userId": 1,
 "id": 1,
 "title": "",
 "body": ""


 */

#Playground {

    struct Post: Codable {
        let userId: Int
        let id: Int
        let title: String
        let body: String
    }

    func fetchPosts() -> AnyPublisher<[Post], Error> {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!

        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [Post].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    var cancellables: Set<AnyCancellable> = []

    let cancellable: () = fetchPosts().sink { completion in
        switch completion {
        case .finished:
            print("Updated UI")
        case .failure(let error):
            print(error)
        }
    } receiveValue: { post in
//        DispatchQueue.main.async{}// not need to do anythig, because the receave value is already on the main thread
        print(post)
    }.store(in: &cancellables)
    
    // Keep the playground (and cancellableS/client) alive long enough
    try await Task.sleep(for: .seconds(3))
    _ = cancellable
}
