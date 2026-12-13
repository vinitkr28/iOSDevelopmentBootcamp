//
//  UnderstandingSubject.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import SwiftUI

struct UnderstandingSubject: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    UnderstandingSubject()
}

#Playground {
    // Subject - publish and they can also subscribe

    // PassthroughSubject

    let passthroughSubject = PassthroughSubject<Int, Never>()

    let cancellableQ1 = passthroughSubject.sink { value in
        //        print(value)
    }

    passthroughSubject.send(1)
    passthroughSubject.send(2)

    // CurrentValueSubject

    let currentValueSubject = CurrentValueSubject<String, Never>("John")

    let cancellableQ2 = currentValueSubject.sink { value in
        print(value)
    }

    currentValueSubject.send("Mary")

    print(currentValueSubject.value)
}
