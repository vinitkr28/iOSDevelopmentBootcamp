//
//  MovieDetailScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S44MovieDetailScreen: View {

    @Environment(\.modelContext) private var context

    let movie: S44Movie

    @State private var title: String = ""
    @State private var year: Int?
    @State private var showReviewScreen: Bool = false

    private func heroChip(_ text: String, systemImage: String) -> some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .lineLimit(1)
            .fixedSize()
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.white.opacity(0.22), in: Capsule())
    }

    var body: some View {
        Form {
            // Hero banner
            SwiftUI.Section {
                VStack(spacing: 10) {
                    Image(systemName: movie.genre.icon)
                        .font(.system(size: 34, weight: .semibold))
                        .foregroundStyle(movie.genre.color)
                        .frame(width: 76, height: 76)
                        .background(.white, in: Circle())
                        .shadow(color: .black.opacity(0.2), radius: 6, y: 3)

                    Text(movie.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)

                    HStack(spacing: 8) {
                        heroChip(movie.genre.title, systemImage: "theatermasks.fill")
                        heroChip(String(movie.year), systemImage: "calendar")
                    }
                    HStack(spacing: 8) {
                        heroChip("\(movie.reviewsCount) reviews", systemImage: "text.bubble.fill")
                        heroChip("\(movie.actorsCount) actors", systemImage: "person.2.fill")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
            }
            .listRowBackground(
                RoundedRectangle(cornerRadius: 20, style: .continuous).fill(movie.genre.gradient)
            )

            SwiftUI.Section {
                TextField("Title", text: $title)
                    .listRowBackground(S44Theme.formRow)
                TextField("Year", value: $year, format: .number.grouping(.never))
                    .keyboardType(.numberPad)
                    .listRowBackground(S44Theme.formRow)
                Button {
                    guard let year = year else { return }

                    movie.title = title
                    movie.year = year

                    do {
                        try context.save()
                    } catch {
                        print(error)
                    }
                } label: {
                    Label("Update", systemImage: "arrow.triangle.2.circlepath")
                }
                .buttonStyle(S44GradientButtonStyle())
                .listRowBackground(Color.clear)
            } header: {
                S44SectionHeader(title: "Details", systemImage: "film.fill")
            }

            SwiftUI.Section {
                Button(
                    action: {
                        showReviewScreen = true
                    },
                    label: {
                        Label("Write a review", systemImage: "plus.bubble.fill")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                )
                .listRowBackground(S44Theme.formRow)

                if movie.reviews.isEmpty {
                    ContentUnavailableView(
                        "No reviews",
                        systemImage: "text.bubble",
                        description: Text("Be the first to review this movie.")
                    )
                    .listRowBackground(Color.clear)
                } else {
                    S44ReviewListView(movie: movie)
                        .listRowBackground(S44Theme.formRow)
                }

            } header: {
                S44SectionHeader(title: "Reviews", systemImage: "star.bubble.fill")
            }

            SwiftUI.Section {
                if movie.actors.isEmpty {
                    Text("No actors available.")
                        .foregroundStyle(.secondary)
                        .listRowBackground(S44Theme.formRow)
                } else {
                    ForEach(movie.actors) { actor in
                        S44ActorCellView(actor: actor)
                            .listRowBackground(S44Theme.formRow)
                    }
                }
            } header: {
                S44SectionHeader(title: "Actors", systemImage: "person.2.fill")
            }
        }
        .scrollContentBackground(.hidden)
        .background(S44Background())
        .navigationTitle(movie.title)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            title = movie.title
            year = movie.year
        }
        .sheet(
            isPresented: $showReviewScreen,
            content: {
                NavigationStack {
                    S44AddReviewScreen(movie: movie)
                }
            }
        )
    }
}

struct S44MovieDetailContainerScreen: View {
    @Environment(\.modelContext) private var context
    @State private var movie: S44Movie?

    var body: some View {
        ZStack {
            if let movie {
                S44MovieDetailScreen(movie: movie)
            }
        }.onAppear {
            movie = S44Movie(title: "Spiderman", year: 2023, genre: .friction)
            context.insert(movie!)
        }
    }
}

#Preview {
    NavigationStack {
        S44MovieDetailContainerScreen().modelContainer(for: [S44Movie.self])
    }
}
