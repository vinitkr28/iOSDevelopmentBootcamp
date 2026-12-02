//
//  iOS_Bootcamp_by_Mohammad_AzamApp.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 02/12/26.
//

import SwiftUI

@main
struct iOS_Bootcamp_by_Mohammad_AzamApp: App {
    
    @StateObject private var appState: AppState = AppState()
    @State private var appState2: AppState2 = AppState2()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentView(title: "Sections")
            }
            // Must be on the stack so navigationDestination views inherit it
            .environmentObject(appState)
            .environment(appState2)
        }
    }
}
