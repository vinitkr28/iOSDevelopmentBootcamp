//
//  ReviewListView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftUI
import SwiftData

struct ReviewListView: View {
    
    @Environment(\.modelContext) private var context

    let reviews: [Review]

    private func deleteReview(indexSet: IndexSet) {
        indexSet.forEach { index in
            let review = reviews[index]
            
            // Remove from the parent's relationship array first so the movie
            // doesn't keep a stale reference to the deleted review.
            review.movie?.reviews.removeAll { $0.persistentModelID == review.persistentModelID }
            
            context.delete(review)
            
            do {
                try context.save()
            } catch {
                print(error)
            }
        }
    }

    var body: some View {
        List {
            ForEach(reviews) { review in
                VStack(alignment: .leading) {
                    Text(review.subject)
                    Text(review.body)
                }
            }.onDelete(perform: deleteReview)
        }
    }
}

#Preview {
    ReviewListView(reviews: [
        Review(subject: "Subject 1", body: "Body 1"),
        Review(subject: "Subject 2", body: "Body 3"),
    ]).modelContainer(for: [Review.self, Section39Movie.self])
}
