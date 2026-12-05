//
//  Sec16.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

struct Section16View: View {
    
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Count: \(count)")
            
            Button("Tap Me") {
                count += 1
            }.buttonStyle(.borderedProminent)
        }.padding()
    }
}

#Preview {
    Section16View()
}
