//
//  Section39ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftUI
import SwiftData

struct S44ContentView: View {

    let section: Section

    var body: some View {
        S44MovieListScreen().modelContainer(for: [S44Movie.self])
    }
}

#Preview {
    NavigationStack {
        S44ContentView(section: sections.first { $0.id == 39 }!)
    }
}
