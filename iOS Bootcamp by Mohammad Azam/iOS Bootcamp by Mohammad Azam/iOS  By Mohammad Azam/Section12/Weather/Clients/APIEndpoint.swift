//
//  APIEndpoint.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 23/11/26.
//

// https://api.openweathermap.org/data/2.5/weather?lat=12.910848095921398&lon=77.6796221304835&appid=2a615afd1bddd3b4510a394ef6e18c1d&units=imperial
// https://api.openweathermap.org/data/2.5/weather?lat=77.2090057&lon=28.6138954&appid=2a615afd1bddd3b4510a394ef6e18c1d&units=imperial
// https://api.openweathermap.org/geo/1.0/direct?q=bangalore&appid=2a615afd1bddd3b4510a394ef6e18c1d
// https://api.openweathermap.org/data/2.5/weather?lat=12.910848095921398&lon=77.6796221304835&appid=2a615afd1bddd3b4510a394ef6e18c1d&units=imperial


// 12.910848095921398, 77.6796221304835

import Foundation

enum APIEndpoint {
    static let baseURL = "https://api.openweathermap.org"
    case coordinatesByLocationName(String)
    case weatherByLatLon(Double, Double)

    private var path: String {
        switch self {
        case .coordinatesByLocationName(let city):
            return
                "/geo/1.0/direct?q=\(city)&appid=\(Constants.Keys.weatherAPIKey)"
        case .weatherByLatLon(let lat, let lon):
            //return "/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(Constants.Keys.weatherAPIKey)&units=imperial"
            return "/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(Constants.Keys.weatherAPIKey)"
        }
    }

    static func endpointURL(for endpoint: APIEndpoint) -> URL {
        let endpointPath = endpoint.path
        return URL(string: baseURL + endpointPath)!
    }
}
