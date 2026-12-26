//
//  OrderCellView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 06/12/26.
//

import SwiftUI

struct DeviceCellView: View {
    let device: Device
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(device.name).accessibilityIdentifier("orderNameText")
                    .bold()
                Text(
                    "\(device.data?.color ?? "NA") (\(device.data?.capacity ?? "NA"))"
                ).accessibilityIdentifier("coffeeNameAndSizeText").opacity(0.5)
            }
            Spacer()
            Text(
                (Double(device.id ?? "") ?? 0) as NSNumber,
                formatter: NumberFormatter.currency
            ).accessibilityIdentifier("coffeePriceText")
            //            Text(device.id ?? "").accessibilityIdentifier("coffeePriceText")
        }
    }
}

#Preview {
    let device = Device(
        name: "Google Pixel 6 Pro",
        data: DeviceData(color: "Cloudy White", capacity: "128 GB")
    )
    DeviceCellView(device: device)
}
