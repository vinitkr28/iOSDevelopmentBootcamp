//
//  Sec08.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

struct Section08View: View {

    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("Count: \(count)").frame(maxWidth: .infinity, maxHeight: .infinity)

            // MARK: Button
            Button("Tap Me") {
                count += 1
            }.buttonStyle(.borderedProminent)
        }.padding()
    }
}

#Preview {
    // TODO: Add NavigationStack
    Section08View()
}
