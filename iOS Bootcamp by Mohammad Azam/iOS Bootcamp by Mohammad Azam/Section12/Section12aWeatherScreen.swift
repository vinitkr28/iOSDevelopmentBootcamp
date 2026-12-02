//
//  WeatherScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 23/11/26.
//

import SwiftUI

struct Section12aWeatherScreen: View {

    let section: Section
    
    @State private var location1:String = ""

    var body: some View {
        VStack {
            Text(location1)
            Button("Get Coordinate") {
                Task {
                    let geocodingClient = GeocoadingClient()
                    let weatherClient = WeatherClient()
                    let location = try! await geocodingClient.coordinateByCity(
                        "Bengaluru"
                    )
                    let weather = try! await weatherClient.fetchWeather(location: location!)
                    print(location!)
                    location1 = "Location:: \(location!), \n\n Weather::\(weather)"
                }
            }
        }
    }
}

#Preview {
    let section12 = Section(
        id: 12,
        title: "Section 12",
        name: "Weather App",
        description: "Implementing Weather App Using Web API and MV Pattern",
        subSections: [
            "46. What we will be building?",
            "47. Register with OpenWeatherMap Service",
            "48. Implementing Client Models or Data Transfer Objects",
            "49. Implementing Endpoints",
            "50. Implementing GeocodingClient",
            "51. Implementing WeatherClient",
            "52. Refactoring and Displaying Weather on the Screen",
        ]
    )
    
    Section12aWeatherScreen(section: section12)
}
