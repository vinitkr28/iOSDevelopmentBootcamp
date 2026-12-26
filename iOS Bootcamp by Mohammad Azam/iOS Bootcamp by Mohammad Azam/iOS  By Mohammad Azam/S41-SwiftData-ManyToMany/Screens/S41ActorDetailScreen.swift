//
//  ActorDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftUI
import SwiftData

struct S41ActorDetailScreen: View {
    
    @Environment(\.modelContext) private var context
    
    let actor: S41Actor
    
    @State private var selectedMovies: Set<S41Movie> = []
    
    var body: some View {
        VStack {
            S41MovieSelectionView(selectedMovies: $selectedMovies)
                .onAppear{
                    selectedMovies = Set(actor.movies)
                }
        }
        .onChange(of: selectedMovies,  {
            actor.movies = Array(selectedMovies)
            
            context.insert(actor)
        })
        .navigationTitle(actor.name)
    }
}

//#Preview {
//    S41ActorDetailScreen()
//}
