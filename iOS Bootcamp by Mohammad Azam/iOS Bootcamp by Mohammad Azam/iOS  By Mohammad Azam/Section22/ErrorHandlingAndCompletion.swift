//
//  Section22Playgraund.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 11/12/26.
//

import Combine
import Foundation
import Playgrounds
import SwiftUI

struct ErrorHandlingAndCompletion: View {
    var body: some View {
        VStack {

        }
    }
}

#Playground {
    enum NumberError: Error {
        case operationFailed
    }
    
    let numberPublisher = [1, 2, 3, 4, 5].publisher
    
    let doublePublisher = numberPublisher.tryMap{ number in
        if number == 4 {
            throw NumberError.operationFailed
        }
        return number * 2
    }.mapError{error in
//        if let numberError = error as? NumberError {
//            return NumberError.operationFailed
//        }
        
        return NumberError.operationFailed
    }
    
    let cancellable = doublePublisher.sink { completion in
        switch completion {
        case .finished:
            print("finished")
        case .failure(let error):
            print(error)
        }
    } receiveValue: { value in
        print(value)

    }
    
    
    

    /*
    let doublePublisher = numberPublisher.tryMap { number in
        if number == 4 {
            throw NumberError.operationFailed
        }

        return number * 2
    }.catch { error in
        if let numberError = error as? NumberError {
            print("Error occured: \(numberError)")
        }

        return Just(0)
    }

    let cancellable = doublePublisher.sink { completion in
        switch completion {
        case .finished:
            print("finished")
        case .failure(let error):
            print(error)
        }
    } receiveValue: { value in
        print(value)

    }
     
     */

    // Keeps the playground alive for 5 seconds so the timer fires
    //    try? await Task.sleep(for: .seconds(5))
    //    cancellable.cancel()
}
