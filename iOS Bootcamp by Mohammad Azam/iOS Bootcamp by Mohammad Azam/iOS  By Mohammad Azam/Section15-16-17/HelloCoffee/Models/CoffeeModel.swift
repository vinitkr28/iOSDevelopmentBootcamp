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
    
    func orderById(_ orderId: Int) -> Order? {
        guard let index = orders.firstIndex(where: { $0.id == orderId }) else { return nil }
        
        return orders[index]
    }

    func populateOrders() async throws {
        orders = try await webservice.getOrders()
    }

    func placeOrder(_ order: Order) async throws {
        let newOrder = try await webservice.placeOrder(order: order)
        orders.append(newOrder)
    }

    func deleteOrder(_ orderId: Int) async throws {
        let deleteOrder = try await webservice.deleteOrder(orderId: orderId)
        orders = orders.filter { $0.id != deleteOrder.id }
    }
    
    func updateOrder(_ order: Order) async throws {
        let updateOrder = try await webservice.updateOrder(order: order)
        
        guard let index = orders.firstIndex(where: {$0.id == updateOrder.id}) else {
            throw CoffeeOrderError.invalidOrderId
        }
        
        orders[index] = updateOrder
    }

    func populateDevices() async throws {
        // To test empty value from API, comment this line.
        devices = try await webservice.getDevices()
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
