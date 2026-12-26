//
//  MovieDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S43MovieDetailScreen: View {

    @Environment(\.modelContext) private var context

    let movie: S43Movie

    @State private var title: String = ""
    @State private var year: Int?
    @State private var showReviewScreen: Bool = false

    var body: some View {
        Form {
            TextField("Title", text: $title)
            TextField("Year", value: $year, format: .number).keyboardType(
                .numberPad
            )
            Button("Update") {
                guard let year = year else { return }

                movie.title = title
                movie.year = year

                do {
                    try context.save()
                } catch {
                    print(error)
                }
            }.buttonStyle(.borderless)

            SwiftUI.Section("Reviews") {
                Button(
                    action: {
                        showReviewScreen = true
                    },
                    label: {
                        Image(systemName: "plus").frame(
                            maxWidth: .infinity,
                            alignment: .trailing
                        )
                    }
                )

                if movie.reviews.isEmpty {
                    ContentUnavailableView {
                        Text("No reviews")
                    }
                } else {
                    S43ReviewListView(movie: movie)
                }

            }
            SwiftUI.Section("Actors") {
                if movie.actors.isEmpty {
                    Text("No actors available.")
                } else {
                    List(movie.actors) { actor in
                        S43ActorCellView(actor: actor)
                    }
                }
            }
        }.onAppear {
            title = movie.title
            year = movie.year
        }
        .sheet(
            isPresented: $showReviewScreen,
            content: {
                NavigationStack {
                    S43AddReviewScreen(movie: movie)
                }
            }
        )
    }
}

struct S43MovieDetailContainerScreen: View {
    @Environment(\.modelContext) private var context
    @State private var movie: S43Movie?

    var body: some View {
        ZStack {
            if let movie {
                S43MovieDetailScreen(movie: movie)
            }
        }.onAppear {
            movie = S43Movie(title: "Spiderman", year: 2023)
            context.insert(movie!)
        }
    }
}

#Preview {
    NavigationStack {
        S43MovieDetailContainerScreen().modelContainer(for: [S43Movie.self])
    }
}
