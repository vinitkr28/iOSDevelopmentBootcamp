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
    
    @StateObject private var model: CoffeeModel
    
    init() {
        var config = Configuration()
        let webService = WebService(baseURL: config.environment.baseURL)
        _model = StateObject(wrappedValue: CoffeeModel(webservice: webService))
    }
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentView(title: "Sections")
            }
            // Must be on the stack so navigationDestination views inherit it
            .environment(\.managedObjectContext, CoreDataManager.shared.viewContext)
            .environmentObject(appState)
            .environment(appState2)
            //inject coffeModel which is in Section15
            .environmentObject(model)
        }
    }
}
