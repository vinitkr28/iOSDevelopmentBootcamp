//
//  ErrorHandlingOperators.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import SwiftUI

struct ErrorHandlingOperators: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    ErrorHandlingOperators()
}

#Playground {

    enum SampleError: Error {
        case operationFailed
    }

    let numberPublisher = [1, 2, 3, 4, 5, 6, 7].publisher

    //    numberPublisher.map{ value in
    let transformPublisher = numberPublisher.tryMap { value in
        if value == 3 {
            throw SampleError.operationFailed
        }

        return value
    }.catch { error in
        //        print(error)
        return Just(0)
    }

    let cancellableP1 = transformPublisher.sink { value in
        //        print(value)
    }

    let transformPublisher2 = numberPublisher.tryMap { value in
        if value == 3 {
            throw SampleError.operationFailed
        }
        return value * 2
    }.replaceError(with: -1)

    let cancellableP2 = transformPublisher2.sink { value in
        //        print(value)
    }

    // Keeps the playground alive for 5 seconds so the timer fires
    try? await Task.sleep(for: .seconds(5))
    cancellableP1.cancel()

    // replace with another publisher

    let fallbackPublisher = Just(-1)

    let transformedPublisher = numberPublisher.tryMap { value in
        if value == 3 {
            throw SampleError.operationFailed
        }
        //        return value * 2
        return Just(value * 2)
    }.replaceError(with: fallbackPublisher)

    let cancellableP3 = transformedPublisher.sink { publisher in
        //        print(publisher)
        let _ = publisher.sink { value in
            //            print(value)
        }
    }

    // retry publisher

    let publisherP = PassthroughSubject<Int, Error>()

    let retriedPublisher = publisherP.tryMap { value in
        if value == 3 {
            throw SampleError.operationFailed
        }
        return value
    }.retry(2)

    let cancellableP4 = retriedPublisher.sink { completion in
        switch completion {
        case .finished:
            print("Publisher has completed.")
        case .failure(let error):
            print("Publisher failed with error \(error)")
        }
    } receiveValue: { value in
        print(value)
    }
    
    publisherP.send(1)
    publisherP.send(2)
    publisherP.send(3) // failed
    publisherP.send(4)
    publisherP.send(5)
    publisherP.send(3) // failed
    publisherP.send(6)
    publisherP.send(7)
    publisherP.send(3) // failed
    publisherP.send(8)
    
    
    // Keeps the playground alive for 5 seconds so the timer fires
//    try? await Task.sleep(for: .seconds(5))
//    cancellableP4.cancel()
}
