//
//  AddReviewScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct AddReviewScreen: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    let movie: Section39Movie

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
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        let review = Review(subject: subject, body: description)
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

struct AddReviewContainerScreen: View {
    @Environment(\.modelContext) private var context
    @State private var movie: Section39Movie?

    var body: some View {
        ZStack {
            if let movie {
                AddReviewScreen(movie: movie)
            }
        }.onAppear {
            movie = Section39Movie(title: "Spiderman", year: 2023)
            context.insert(movie!)
        }
    }
}

#Preview {
    NavigationStack {
        AddReviewContainerScreen().modelContainer(for: [Section39Movie.self])
    }
}
