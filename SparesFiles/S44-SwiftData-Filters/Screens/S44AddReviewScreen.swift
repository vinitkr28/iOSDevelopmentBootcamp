//
//  AddReviewScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S44AddReviewScreen: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    let movie: S44Movie

    @State private var subject: String = ""
    @State private var description: String = ""

    private var isFormValid: Bool {
        !subject.isEmptyOrWhitespace && !description.isEmptyOrWhitespace
    }

    var body: some View {
        Form {
            // Movie banner
            SwiftUI.Section {
                HStack(spacing: 14) {
                    S44GenreIcon(genre: movie.genre, size: 52)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(movie.title)
                            .font(.title3.bold())
                            .foregroundStyle(.white)
                        Text("\(movie.genre.title) • \(String(movie.year))")
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.white.opacity(0.85))
                    }
                    Spacer()
                }
                .padding(.vertical, 6)
            }
            .listRowBackground(
                RoundedRectangle(cornerRadius: 16, style: .continuous).fill(movie.genre.gradient)
            )

            SwiftUI.Section {
                TextField("Subject", text: $subject)
                    .listRowBackground(S44Theme.formRow)
                TextField("Body", text: $description, axis: .vertical)
                    .lineLimit(4...8)
                    .listRowBackground(S44Theme.formRow)
            } header: {
                S44SectionHeader(title: "Your review", systemImage: "text.bubble.fill")
            }
        }
        .scrollContentBackground(.hidden)
        .background(S44Background())
        .navigationTitle("Review")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) { Button("Close") { dismiss() } }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    let review = S44Review(subject: subject, body: description)
                    review.movie = movie
                    context.insert(review)

                    do {
                        try context.save()
                        movie.reviews.append(review)
                    } catch {
                        print(error)
                    }

                    dismiss()

                }
                .fontWeight(.bold)
                .disabled(!isFormValid)
            }
        }
    }
}

struct S44AddReviewContainerScreen: View {
    @Environment(\.modelContext) private var context
    @State private var movie: S44Movie?

    var body: some View {
        ZStack {
            if let movie {
                S44AddReviewScreen(movie: movie)
            }
        }.onAppear {
            movie = S44Movie(title: "Spiderman", year: 2023, genre: .friction)
            context.insert(movie!)
        }
    }
}

#Preview {
    NavigationStack {
        S44AddReviewContainerScreen().modelContainer(for: [S44Movie.self])
    }
}
