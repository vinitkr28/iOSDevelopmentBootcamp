//
//  TransformationOperators.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 11/12/26.
//

import Combine
import CoreData
import Playgrounds
import SwiftUI

struct TransformationOperators: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    TransformationOperators()
}

#Playground {
    let numberPublisher = (1...5).publisher

//    let squarePublisher = numberPublisher.map { $0 * $0 }
    let squarePublisher = numberPublisher.map { "Item: \($0 * $0)" }

    let cancellable = squarePublisher.sink { value in
//        print(value)
    }
    
    
    
    // Flatmap:-
    let namePublisher = ["John", "Mary", "Steven"].publisher
    
    let flattedNamePublisher = namePublisher.flatMap{ name in
        name.publisher
    }
    
    let cancellable2 =  flattedNamePublisher.sink{char in
//        print(char)
    }
    
    // merge:-
    
    let publisher1 = [1, 2, 3].publisher
    let publisher2 = [4, 5, 6].publisher
    
    let publisher3 = ["name1", "name2", "name3"].publisher
    
    let mergedPublisher = Publishers.Merge(publisher1, publisher2)
//    let mergedPublisher = Publishers.Merge(publisher1, publisher3)
    
    let cancellable3 = mergedPublisher.sink{value in
    print(value)
    }
}

