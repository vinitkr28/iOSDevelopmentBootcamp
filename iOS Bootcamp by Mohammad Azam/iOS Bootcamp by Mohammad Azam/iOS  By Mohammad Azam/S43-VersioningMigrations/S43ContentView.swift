//
//  Section39ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftUI
import SwiftData

struct S43ContentView: View {

    let section: Section

    var body: some View {
        S43MovieListScreen().modelContainer(for: [S43Movie.self])
    }
}

#Preview {
    NavigationStack {
        S43ContentView(section: sections.first { $0.id == 39 }!)
    }
}
