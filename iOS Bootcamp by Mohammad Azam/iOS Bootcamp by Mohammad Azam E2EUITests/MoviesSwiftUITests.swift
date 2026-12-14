//
//  MoviesS.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 15/12/26.
//
// For the File: 1. String+Extensions, 2. Movie, 3. HTTPClient
// In the Identifier and Type -> Target Membership => include iOS Bootcamp by Mohammad Azam E2EUITests

import XCTest
import Combine

final class MoviesSwiftUITests: XCTestCase {

    private var cancellables: Set<AnyCancellable> = []

    func testFeatchMovies() throws {

        let httpClient = HTTPClient()
        let exception = XCTestExpectation(description: "Recievec movies")

        httpClient.fetchMovies(search: "Batman")
            .sink { completion in
                switch completion {
                case .finished: break
                case .failure(let error):
                    XCTFail("Request failed with error \(error)")
                }
            } receiveValue: { movies in
                XCTAssertTrue(movies.count > 0)
                exception.fulfill()
            }.store(in: &cancellables)

        wait(for: [exception], timeout: 5.0)
    }
}
// Some time run symbol is not appearing to run the test case then reboot the xcode
// or To run the test click on -> Product -> Test
// or Command + U
