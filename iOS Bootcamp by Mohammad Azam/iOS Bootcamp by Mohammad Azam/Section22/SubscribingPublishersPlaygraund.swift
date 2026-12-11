//
//  Section22Playgraund.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 11/12/26.
//

import Combine
import Foundation
import SwiftUI
import Playgrounds

struct SubscribingPublishersPlaygraund: View {
    var body: some View {
        
    }
}

#Playground {

    //    let timerPublisher = Timer.publish(every: 1, on: .main, in: .common)
    //    let cancellable = timerPublisher.autoconnect().sink { timestamp in
    //        print("Timestamp: \(timestamp)")
    //    }
    //    _ = cancellable

    let timerPublisher = Timer.publish(every: 1, on: .main, in: .common)
    let cancellable = timerPublisher.autoconnect().sink { timestamp in
        print("Timestamp: \(timestamp)")
    }

    // Keeps the playground alive for 5 seconds so the timer fires
    try? await Task.sleep(for: .seconds(5))
    cancellable.cancel()
}
