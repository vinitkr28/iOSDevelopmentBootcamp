//
//  ReviewListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftData
import SwiftUI

/// Rows only (no List of its own) so it can sit directly inside a Form/List section.
struct S44ReviewListView: View {

    @Environment(\.modelContext) private var context

    let movie: S44Movie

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
        ForEach(movie.reviews) { review in
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "quote.opening")
                    .font(.footnote.weight(.bold))
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 30)
                    .background(
                        LinearGradient(colors: [.orange, .pink], startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: Circle()
                    )

                VStack(alignment: .leading, spacing: 3) {
                    Text(review.subject).font(.headline)
                    Text(review.body)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 2)
        }.onDelete(perform: deleteReview)
    }
}

#Preview {
    let movie = S44Movie(title: "Hera Pheri", year: 1995, genre: .comedy)
    // #Preview is a result builder, so a bare assignment statement isn't allowed;
    // bind it to `_` instead.
    let _ = movie.reviews = [
        S44Review(subject: "Subject 1", body: "Body 1"),
        S44Review(subject: "Subject 2", body: "Body 3"),
    ]
    List {
        S44ReviewListView(movie: movie)
    }
    .modelContainer(for: [
        S44Review.self, S44Movie.self,
    ])
}
