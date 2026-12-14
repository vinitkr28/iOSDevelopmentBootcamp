//
//  TestingCombine.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 15/12/26.
//

import Combine
import Playgrounds
import UIKit
import XCTest

class HelloCombineTests: XCTestCase {
    func testFirstTest() {

        let expection = XCTestExpectation(description: "Received value")

        let publisher = Just("Hello World!")

        let _ = publisher.sink { value in
            XCTAssertEqual(value, "Hello World!")
            expection.fulfill()
        }
        
        wait(for: [expection], timeout: 1.0)

    }
}

// To run intothe playgraund
//HelloCombineTests.defaultTestSuite.run()

