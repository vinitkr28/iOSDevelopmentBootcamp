//
//  CoffeeModel.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 06/12/26.
// Aggregate Root

import Combine
import Foundation

@MainActor
class CoffeeModel: ObservableObject {

    let webservice: WebService

    @Published private(set) var orders: [Order] = []
    @Published private(set) var devices: [Device] = []

    init(webservice: WebService) {
        self.webservice = webservice
    }
    
    

    func populateOrders() async throws {
        orders = try await webservice.getOrders()
    }
    
    func placeOrder(_ order: Order) async throws {
        let newOrder = try await webservice.placeOrder(order: order)
        orders.append(newOrder)
    }
    
    func populateDevices() async throws {
        // To test empty value from API, comment this line.
//        devices = try await webservice.getDevices()
    }
}

/*
@MainActor
@Observable
class CoffeeModel {

    @ObservationIgnored let webservice: WebService

    private(set) var orders: [Order] = []

    init(webservice: WebService) {
        self.webservice = webservice
    }

    func populateOrders() async throws {
       orders = try await webservice.getOrders()
    }
}
*/
