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
    @State private var hintOffset: CGFloat = 0

    @EnvironmentObject private var model: CoffeeModel

    func populateOrders() async {
        do {
            try await model.populateOrders()
        } catch {
            print(error)
        }
    }

    /// Slides the first row left and back so the user can see it is swipeable to delete.
    func playSwipeHint() async {
        guard !model.devices.isEmpty else { return }
        try? await Task.sleep(for: .milliseconds(400))
        withAnimation(.easeOut(duration: 0.4)) { hintOffset = -80 }
        try? await Task.sleep(for: .milliseconds(900))
        withAnimation(.easeInOut(duration: 0.4)) { hintOffset = 0 }
    }

    func populateDevices() async {
        do {
            try await model.populateDevices()
        } catch {
            print(error)
        }
    }

    private func deleteOrder(_ indexSet: IndexSet) {
        indexSet.forEach { index in
            let order = model.orders[index]
            guard let orderId = order.id else {
                return
            }
            Task {
                do { try await model.deleteOrder(orderId) } catch {
                    print(error)
                }
            }
        }
    }

    var body: some View {
        //        VStack(spacing: 16) {
        VStack {
            if model.devices.isEmpty {
                Text("No orders found").accessibilityIdentifier("noOrdersText")
            }
            /*
            List(model.devices) { device in
                DeviceCellView(device: device)
            }
            */
            List {
                ForEach(model.devices) { device in
                    NavigationLink(value: device.id){
                        DeviceCellView(device: device)
                    }
                        // Only the first row peeks to hint at swipe-to-delete.
                        .offset(
                            x: device.id == model.devices.first?.id
                                ? hintOffset : 0
                        )
                        .background(alignment: .trailing) {
                            if device.id == model.devices.first?.id {
                                Image(systemName: "trash")
                                    .foregroundStyle(.white)
                                    .padding(.trailing, 16)
                                    .frame(
                                        maxWidth: .infinity,
                                        maxHeight: .infinity,
                                        alignment: .trailing
                                    )
                                    .background(.red)
                                    .opacity(hintOffset < 0 ? 1 : 0)
                            }
                        }
                }.onDelete(perform: deleteOrder)
            }.accessibilityIdentifier("orderList")
        }.navigationDestination(for: Int.self) { orderId in
            OrderDetailView(orderId: orderId)
        }
            .task {
            await populateDevices()
            await playSwipeHint()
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
