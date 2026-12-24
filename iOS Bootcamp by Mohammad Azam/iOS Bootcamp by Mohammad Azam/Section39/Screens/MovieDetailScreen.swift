//
//  MovieDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct MovieDetailScreen: View {

    @Environment(\.modelContext) private var context

    let movie: Section39Movie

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

                /*
                if let reviews = movie.reviews {
                    if reviews.isEmpty {
                        ContentUnavailableView {
                            Text("No reviews")
                        }
                    } else {
//                        Text("List of reviews")
//                        ReviewListView(reviews: movie.reviews!)
                        ReviewListView(reviews: reviews)
                    }
                }
                */
                
                if movie.reviews.isEmpty {
                        ContentUnavailableView {
                            Text("No reviews")
                        }
                    } else {
//                        Text("List of reviews")
//                        ReviewListView(reviews: movie.reviews!)
//                        ReviewListView(reviews: movie)
                        ReviewListView2(movie: movie)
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
                    AddReviewScreen(movie: movie)
                }
            }
        )
    }
}

struct MovieDetailContainerScreen: View {
    @Environment(\.modelContext) private var context
    @State private var movie: Section39Movie?

    var body: some View {
        ZStack {
            if let movie {
                MovieDetailScreen(movie: movie)
            }
        }.onAppear {
            movie = Section39Movie(title: "Spiderman", year: 2023)
            context.insert(movie!)
        }
    }
}

#Preview {
    NavigationStack {
        MovieDetailContainerScreen().modelContainer(for: [Section39Movie.self])
    }
}
