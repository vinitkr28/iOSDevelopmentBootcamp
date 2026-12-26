//
//  FilteringOperations.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import SwiftUI

struct FilteringOperations: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    FilteringOperations()
}

#Playground {
    //filter
    let numberPublisher = (1...10).publisher

    let evenNumberPublisher = numberPublisher.filter { $0 % 2 == 0 }

    let cancellable = evenNumberPublisher.sink { value in
        //        print(value)
    }

    // compactMap

    let stringPublisher = ["1", "2", "3", "4", "A"].publisher

    let numberPublisher2 = stringPublisher.compactMap { Int($0) }
    let numberPublisher3 = stringPublisher.map { Int($0) }

    let cancellable2 = numberPublisher3.sink { value in
        //    print(value)
    }

    // debounce
    // pass through subject
    let textPublisher = PassthroughSubject<String, Never>()

    let debouncedPublisher = textPublisher.debounce(
        for: .seconds(0.3),
        scheduler: DispatchQueue.main
    )

    let cancellable3 = debouncedPublisher.sink { value in
//        print(value)
    }

    textPublisher.send("A1")
    textPublisher.send("B2")
    textPublisher.send("C3")
    textPublisher.send("D4")
    textPublisher.send("E5")
    textPublisher.send("F6")
    textPublisher.send("G7")
    
    
    // combileLatest
    
    let publisher1 = CurrentValueSubject<Int, Never>(1)
    let publisher2 = CurrentValueSubject<Int, Never>(2)
    let publisher3 = CurrentValueSubject<String, Never>("Hello World")
    
    let combinePublish = publisher1.combineLatest(publisher3)
    
    let cancellable4 = combinePublish.sink{value1, value2 in
//        print("Value 1: \(value1), Value 2: \(value2)")
    }
    
    publisher1.send(3)
//    publisher2.send(4)
    publisher3.send("Introduction to Combine")
    

    
    // zip
    
    let publisherA1 = [1, 2, 3].publisher
    let publisherA2 = ["A", "B", "C", "D", "E"].publisher
    let publisherA3 = ["John", "Doe", "Mary", "Steven"].publisher
    
    let zipPublisher = publisherA1.zip(publisherA2)
//    let zipPublisher = publisherA1.zip(publisherA2)zip(publisherA3)
    
    let cancellable5 = zipPublisher.sink{value1, value2 in
//        print("Value1: \(value1), Value2: \(value2)")
    }
    
    
    let zippedPublisher2 = Publishers.Zip(publisherA1, publisherA2)
    let zippedPublisher3 = Publishers.Zip3(publisherA1, publisherA2, publisherA3)
    
    let cancellable6 = zippedPublisher3.sink { value in
//        print("Value0: \(value.0), Value1: \(value.1), Value2: \(value.2)")
    }
    
    
    
    // switchToLatest
    
    let outerPublisher = PassthroughSubject<AnyPublisher<Int, Never>, Never>()
    let innerPublisher1 = CurrentValueSubject<Int, Never>(1)
    let innerPublisher2 = CurrentValueSubject<Int, Never>(2)
    
    let cancellable7 = outerPublisher.switchToLatest().sink{ value in
        print(value)
        
    }
    
    outerPublisher.send(AnyPublisher(innerPublisher1))
    innerPublisher1.send(10)
    
    outerPublisher.send(AnyPublisher(publisher2))
    innerPublisher2.send(20)
    
    
    // Keeps the playground alive for 5 seconds so the timer fires
    try? await Task.sleep(for: .seconds(5))
    cancellable7.cancel()
}
