//
//  ActorDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftUI
import SwiftData

struct S44ActorDetailScreen: View {
    
    @Environment(\.modelContext) private var context
    
    let actor: S44Actor
    
    @State private var selectedMovies: Set<S44Movie> = []
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                S44Avatar(name: actor.name, size: 92)
                Text(actor.name).font(.title2.bold())
                Text("^[\(selectedMovies.count) movie](inflect: true) selected")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(S44Theme.brandGradient, in: Capsule())
                Text("Tap a movie to add or remove it from this actor.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 16)

            S44MovieSelectionView(selectedMovies: $selectedMovies)
                .onAppear{
                    selectedMovies = Set(actor.movies)
                }
        }
        .background(S44Background())
        .onChange(of: selectedMovies,  {
            actor.movies = Array(selectedMovies)
            
            context.insert(actor)
        })
        .navigationTitle(actor.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
