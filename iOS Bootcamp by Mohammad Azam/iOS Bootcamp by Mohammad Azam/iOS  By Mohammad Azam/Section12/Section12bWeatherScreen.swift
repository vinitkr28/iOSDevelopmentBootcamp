//
//  Section12bWeatherScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 23/11/26.
//

import SwiftUI

struct Section12bWeatherScreen: View {

    let section: Section

    @State private var city: String = ""
    @State private var locationName: String = ""
    @State private var isFetchingWeather: Bool = false

    let geocordinateClient = GeocoadingClient()
    let weatherClient = WeatherClient()

    @State private var weather: Weather?

    private func featchWeather() async {
        do {
            guard
                let location = try await geocordinateClient.coordinateByCity(
                    city
                )
            else {
                return
            }

            locationName = "\(location.name), \(location.state)(\(location.country))"
            weather = try await weatherClient.fetchWeather(location: location)
        } catch {
            print(error)
        }
    }

    var body: some View {
        VStack {
            TextField("City", text: $city)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    isFetchingWeather = true
                }.task(id: isFetchingWeather) {
                    if isFetchingWeather {
                        await featchWeather()
                        isFetchingWeather = false
                        city = ""
                    }
                }
            Spacer()
            if let weather {
                Text("Temperature at \(locationName):\n")
                Text(MeasurementFormatter.temperature(value: weather.temp))
                    .font(.system(size: 100))
            }
            Spacer()
        }.padding()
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
    Section12bWeatherScreen(section: section12)
}
