//
//  Services.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 06/12/26.
//

import Foundation

enum WebServiceError: Error {
    case badRequest
    case decodingError
    case badUrl
}

class WebService {

    private var baseURL: URL

    init(baseURL: URL) {
        self.baseURL = baseURL
    }

    func updateOrder(order: Order) async throws -> Order {
        guard let orderId = order.id else {
            throw WebServiceError.badRequest
        }

        guard
            let url = URL(
                string: Endpoints.updateOrder(orderId).path,
                relativeTo: baseURL
            )
        else {
            throw WebServiceError.badRequest
        }

        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(order)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw WebServiceError.badRequest
        }

        guard
            let updatedOrder = try? JSONDecoder().decode(Order.self, from: data)
        else {
            throw WebServiceError.decodingError
        }

        return updatedOrder
    }

    func deleteOrder(orderId: Int) async throws -> Order {
        guard
            let url = URL(
                string: Endpoints.deleteOrder(orderId).path,
                relativeTo: baseURL
            )
        else {
            throw WebServiceError.badUrl
        }

        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw WebServiceError.badRequest
        }

        guard
            let deleteOrder = try? JSONDecoder().decode(Order.self, from: data)
        else {
            throw WebServiceError.decodingError
        }

        return deleteOrder
    }

    func placeOrder(order: Order) async throws -> Order {
        guard
            let url = URL(
                string: Endpoints.placeOrder.path,
                relativeTo: baseURL
            )
        else {
            throw WebServiceError.badUrl
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(order)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw WebServiceError.badRequest
        }

        guard let newOrder = try? JSONDecoder().decode(Order.self, from: data)
        else {
            throw WebServiceError.decodingError
        }

        return newOrder
    }

    func getOrders() async throws -> [Order] {

        guard
            let url = URL(
                //                string: "https://island-bramble.glitch.me/test/orders"
                string: Endpoints.allOrders.path,
                relativeTo: baseURL
            )
        else {
            throw WebServiceError.badUrl
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw WebServiceError.badRequest
        }

        guard let orders = try? JSONDecoder().decode([Order].self, from: data)
        else {
            throw WebServiceError.decodingError
        }

        return orders
    }

    func getDevices() async throws -> [Device] {

        guard
            let url = URL(
                string: "https://api.restful-api.dev/objects"
            )
        else {
            throw WebServiceError.badUrl
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
            httpResponse.statusCode == 200
        else {
            throw WebServiceError.badRequest
        }

        //        print("data: \(data)\n response: \(response)")

        do {
            return try JSONDecoder().decode([Device].self, from: data)
        } catch {
            print("Device decoding failed: \(error)")
            throw WebServiceError.decodingError
        }
    }
}

/*

 Create order    POST    https://island-bramble.glitch.me/test/orders
 Delete order    DELETE    https://island-bramble.glitch.me/test/orders/:id
 Update order    PUT    https://island-bramble.glitch.me/test/orders/:id

 Complete CRUD URLs – RESTful API
 Base URL:  https://api.restful-api.dev
 Operation              Method              URL
 Get all objects        GET                 /objects
 Get object by ID       GET                 /objects/7
 Create object          POST                /objects
 Update object          PUT                 /objects/7
 Partially update       PATCH               /objects/7
 Delete object          DELETE              /objects/7

 */
