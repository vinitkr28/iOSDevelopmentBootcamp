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

class SubscriptionLifecycleViewModel: ObservableObject {
    @Published var value: Int = 0
    private var cancellable: AnyCancellable?

    init() {
        let publisher = Timer.publish(every: 1.0, on: .main, in: .default)
            .autoconnect()
            .map {
                _ in self.value + 1
            }

        cancellable = publisher.assign(to: \.value, on: self)
        
    }
    
    func cancellSubscription() {
        cancellable?.cancel()
    }
}

struct SubscriptionLifecycle: View {

    @StateObject private var vm = SubscriptionLifecycleViewModel()

    var body: some View {
        VStack {
            Text("\(vm.value)").font(.largeTitle)
        }
        .onDisappear{
            // this method called multiple times
        }
        .padding()
    }
    
    
}

#Preview {
    SubscriptionLifecycle()
}

#Playground {

    let numberPublisher = (1...10).publisher

    let cancellable = numberPublisher.sink { value in
        print(value)
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
        cancellable.cancel()
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
        cancellable.cancel()
    }
}
