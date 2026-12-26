//
//  CostomOperators.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 14/12/26.
//

import Combine
import Playgrounds
import UIKit

extension Publisher where Output == Int {
    func filterEvenNumbers() -> AnyPublisher<Int, Failure> {
        return self.filter { $0 % 2 == 0 }.eraseToAnyPublisher()
    }

    func filterOddNumbers() -> AnyPublisher<Int, Failure> {
        return self.filter { $0 % 2 != 0 }.eraseToAnyPublisher()
    }

    // Custom operator with parameter
    func filterNumbersGreaterThan(_ value: Int) -> AnyPublisher<Int, Failure> {
        return self.filter { $0 > value }.eraseToAnyPublisher()
    }

    // Custom operator based on the existing operator
    func mapAndFilter<T>(
        _ transform: @escaping (Output) -> T,
        _ isIncluded: @escaping (T) -> Bool
    ) -> AnyPublisher<T, Failure> {
        return
            self
            .map { transform($0) }
            .filter { isIncluded($0) }
            .eraseToAnyPublisher()
    }
}

#Playground {
    let publisher = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].publisher

    print("** filterEvenNumbers **")
    let cancellable1 = publisher.filterEvenNumbers()
        .sink { value in
            //            print(value)
        }

    print("** filterNumbersGreaterThan **")
    let cancellable2 = publisher.filterNumbersGreaterThan(5)
        .sink { value in
            //            print(value)
        }

    print("** mapAndFilter **")
    let cancellable3 = publisher.mapAndFilter({ $0 * 3 }) { value in
        return value % 2 == 0
    }.sink { value in
        //        print(value)
    }

    print("** Debugging Combine code **")
    let cancellable4 =
        publisher
        .map { $0 * 3 }
        //        .print("Debug")
        .filter { $0 % 2 == 0 }
        //        .print("Debug")
        .sink { value in
            //            print(value)
        }

    print("** Handle Events **")
    let cancellable5 = publisher.handleEvents { _ in
        print("Subscription received")
    } receiveOutput: { value in
        print("receivedOutput")
        print(value)
    } receiveCompletion: { completion in
        print("receivedCompletion")
    } receiveCancel: {
        print("receiveCancel")
    } receiveRequest: { _ in
        print("receiveRequest")
    }
    .map { $0 * 3 }
    .filter { $0 % 2 == 0 }
    .sink { value in
        print("sink: \(value)")
    }
}
