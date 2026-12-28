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
            SwiftUI.Section(movie.title) {}
            TextField("Subject", text: $subject)
            TextField("Body", text: $description)
        }.navigationTitle("Review")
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

                    }.disabled(!isFormValid)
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
