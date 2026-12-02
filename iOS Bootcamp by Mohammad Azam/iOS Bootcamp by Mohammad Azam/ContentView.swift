//
//  ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 02/12/26.
//

import SwiftUI

struct ContentView: View {

    let title: String

    let ccc: [String] = ["one", "two"]

    var body: some View {
        List(ccc, id: \.self) { cc in
            NavigationLink(value: cc) {
                Text(cc)

            }
        }.navigationTitle("ddd")
            .navigationDestination(for: String.self) {
                c in
                SectionsScreen(title: "Sections")
            }
    }
}

#Preview {
    
    @Previewable @StateObject var appState = AppState()
    @Previewable @State var appState2 = AppState2()

    NavigationStack {
        ContentView(title: "")
    }// Must be on the stack so navigationDestination views inherit it
    .environmentObject(appState)
    .environment(appState2)
}
