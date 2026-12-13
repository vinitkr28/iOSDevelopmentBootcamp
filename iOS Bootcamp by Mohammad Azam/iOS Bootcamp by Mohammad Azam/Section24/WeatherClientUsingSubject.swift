//
//  WeatherClientUsingSubject.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 13/12/26.
//

import Combine
import Foundation
import Playgrounds
import SwiftUI
import UIKit

struct WeatherClientUsingSubject: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

//#Preview {
//    WeatherClientUsingSubject()
//}

#Playground {
    final class WeatherClient: @unchecked Sendable {
        let update = PassthroughSubject<Int, Never>()

        func fetchWeather() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                [weak self] in
                self?.update.send((Int.random(in: 32...100)))
            }
        }
    }

    let client = WeatherClient()

    let cancellableS = client.update.sink { value in
        print(value)
    }
    
    client.fetchWeather()
    
    // Keep the playground (and cancellableS/client) alive long enough
    try await Task.sleep(for: .seconds(3))
    _ = cancellableS
}
