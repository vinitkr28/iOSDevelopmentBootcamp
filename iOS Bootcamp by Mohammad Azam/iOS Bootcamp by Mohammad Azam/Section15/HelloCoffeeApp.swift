//
//  Sec15.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

struct HelloCoffeeApp: View {

    let section: Section

    @State private var isPresented: Bool = false
    
    @EnvironmentObject private var model: CoffeeModel

    func populateOrders() async {
        do {
            try await model.populateOrders()
        } catch {
            print(error)
        }
    }

    func populateDevices() async {
        do {
            try await model.populateDevices()
        } catch {
            print(error)
        }
    }

    var body: some View {
        //        VStack(spacing: 16) {
        VStack {
            if model.devices.isEmpty {
                Text("No orders found").accessibilityIdentifier("noOrdersText")
            }
            List(model.devices) { device in
                DeviceCellView(device: device)
            }
        }.task {
            await populateDevices()
        }
        .sheet(isPresented: $isPresented, content: { AddCoffeeView() })
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Add New Order") {
                    isPresented = true
                }.accessibilityIdentifier("addNewOrderButton")
            }
        }
    }
}

#Preview {
    // TODO: Add NavigationStack

    let section15 = Section(
        id: 15,
        title: "Section 15",
        name: "Coffee Order App 1",
        description:
            "MV Pattern: Coffee Order App - Getting Started and Displaying Orders",
        subSections: [
            "63. What we will be building?",
            "64. Understanding the App Architecture",
            "65. Tour of the Server",
            "66. Resource: TEST Server Endpoints",
            "67. Resource: PROD Server Endpoints",
            "68. Implementing Webservice and Order Model",
            "69. Implementing CoffeeModel Aggregate Root",
            "70. Displaying All Coffee Orders",
        ]
    )
    var config = Configuration()
    NavigationStack {
        HelloCoffeeApp(section: section15).environmentObject(
            CoffeeModel(
                webservice: WebService(baseURL: config.environment.baseURL)
            )
        )
    }
}
