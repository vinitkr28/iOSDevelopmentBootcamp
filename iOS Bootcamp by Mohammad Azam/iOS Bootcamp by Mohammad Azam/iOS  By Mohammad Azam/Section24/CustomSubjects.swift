//
//  CustomSubjects.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import UIKit

#Playground {
    class EvenSubject<Failure: Error>: Subject {
        typealias Output = Int

        private let wrapped: PassthroughSubject<Int, Failure>

        init(_ initialValue: Int) {
            self.wrapped = PassthroughSubject()
            let evenInitialValue = initialValue % 2 == 0 ? initialValue : 0
            send(evenInitialValue)
        }

        func send(subscription: any Subscription) {
            wrapped.send(subscription: subscription)
        }

        func send(_ value: Output) {
            if value % 2 == 0 {
                wrapped.send(value)
            }
        }

        func send(completion: Subscribers.Completion<Failure>) {
            wrapped.send(completion: completion)
        }

        func receive<S>(subscriber: S)
        where S: Subscriber, Failure == S.Failure, Int == S.Input {
            wrapped.receive(subscriber: subscriber)
        }
    }

    let subject = EvenSubject<Never>(4)

    let cancellableR = subject.sink { value in
        print(value)
    }

    subject.send(12)
    subject.send(13)
    subject.send(20)
}
