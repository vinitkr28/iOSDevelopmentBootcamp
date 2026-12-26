//
//  Section22Playgraund.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 11/12/26.
//

import Playgrounds
import Combine

#Playground {
    let greeting = "Hello, Playgraund"
    print(greeting)
    
    //Publishers and Subscribers
    
    let publisher = Just("Hello World")
    
    let cancellable = publisher.sink{ value in
        print(value)
        
    }
    
    // cancellable is not required
//    cancellable.cancel()
    
    
    // Sequence Publisher
    let numberPublisher = [1, 2, 3, 4, 5, 6, 7, 8, 9].publisher
    
    let doublePublisher = numberPublisher.map{ $0 * 2 }

    doublePublisher.sink{ value in
        print(value)
    }
    
}


