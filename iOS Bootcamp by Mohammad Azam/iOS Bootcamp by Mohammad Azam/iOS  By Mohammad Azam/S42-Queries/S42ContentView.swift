//
//  Section39ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftUI
import SwiftData

struct S42ContentView: View {

    let section: Section

    var body: some View {
        S42MovieListScreen().modelContainer(for: [S42Movie.self])
    }
}

#Preview {
    NavigationStack {
        S42ContentView(section: sections.first { $0.id == 39 }!)
    }
}
