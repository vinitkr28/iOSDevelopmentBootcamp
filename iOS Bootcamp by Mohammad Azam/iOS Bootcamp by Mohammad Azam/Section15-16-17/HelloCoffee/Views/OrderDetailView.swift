//
//  OrderDetailView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 09/12/26.
//

import SwiftUI

struct OrderDetailView: View {
    let orderId: Int

    @EnvironmentObject private var model: CoffeeModel
    @State private var isPresented: Bool = false

    var body: some View {
        VStack {
            if let order = model.orderById(orderId) {
                VStack(alignment: .leading, spacing: 10) {
                    Text(order.coffeeName)
                        .font(.title)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityIdentifier("coffeeNameText")
                    Text(order.size.rawValue)
                        .opacity(0.5)
                    Text(
                        order.total as NSNumber,
                        formatter: NumberFormatter.currency
                    )
                    
                    HStack {
                        Spacer()
                        Button("Delete Ordeer") {

                        }
                        Button("Edit Order") {
                            isPresented = true
                        }.accessibilityIdentifier("editOrderButton")
                        Spacer()
                    }
                }.sheet(isPresented: $isPresented) {
                    AddCoffeeView()
                }
                
            }
            Spacer()
        }.padding()
    }
}

#Preview {
    var config = Configuration()
    OrderDetailView(orderId: 1).environmentObject(
        CoffeeModel(webservice: WebService(baseURL: config.environment.baseURL))
    )
}
