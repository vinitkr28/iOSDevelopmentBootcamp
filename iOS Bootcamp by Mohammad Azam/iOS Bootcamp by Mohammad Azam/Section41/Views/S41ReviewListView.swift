//
//  ReviewListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

struct S41ReviewListView: View {

    @Environment(\.modelContext) private var context

    let movie: S41Movie

    private func deleteReview(indexSet: IndexSet) {
        indexSet.forEach { index in
            let review = movie.reviews[index]

            context.delete(review)

            do {
                movie.reviews.remove(at: index)
                try context.save()
            } catch {
                print(error.localizedDescription)
            }
        }
    }

    var body: some View {
        List {
            ForEach(movie.reviews) { review in
                VStack(alignment: .leading) {
                    Text(review.subject)
                    Text(review.body)
                }
            }.onDelete(perform: deleteReview)
        }
    }
}

#Preview {
    let movie = S41Movie(title: "Hera Pheri", year: 1995)
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ = movie.reviews = [
        S41Review(subject: "Subject 1", body: "Body 1"),
        S41Review(subject: "Subject 2", body: "Body 3"),
    ]
    S41ReviewListView(movie: movie).modelContainer(for: [
        S41Review.self, S41Movie.self,
    ])
}
