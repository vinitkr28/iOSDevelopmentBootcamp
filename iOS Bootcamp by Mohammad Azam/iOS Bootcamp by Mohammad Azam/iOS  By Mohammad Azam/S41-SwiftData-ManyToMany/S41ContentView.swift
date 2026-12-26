//
//  Section39ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftUI
import SwiftData

struct S41ContentView: View {

    let section: Section

    var body: some View {
        S41MovieListScreen().modelContainer(for: [S41Movie.self])
    }
}

#Preview {
    NavigationStack {
        S41ContentView(section: sections.first { $0.id == 39 }!)
    }
}
