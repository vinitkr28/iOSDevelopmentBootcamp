//
//  View+Extensions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 06/12/26.
//

import Foundation
import SwiftUI

extension View {
    func centerHorizontally() -> some View {
        HStack {
            Spacer()
            self
            Spacer()
        }
    }

    @ViewBuilder
    func visible(_ value: Bool) -> some View {
        switch value {
        case true:
            self
        case false:
            EmptyView()

        }
    }
}
