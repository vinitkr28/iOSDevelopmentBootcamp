//
//  AddMovieScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S42AddMovieScreen: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var title: String = ""
    @State private var year: Int?
    @State private var selectedActor: Set<S42Actor> = []

    private var isValidForm: Bool {
        !title.isEmptyOrWhitespace && year != nil && !selectedActor.isEmpty
    }

    var body: some View {
        Form {
            TextField("Title", text: $title)
            TextField("Year", value: $year, format: .number).keyboardType(
                .numberPad
            )

            SwiftUI.Section("Select Actors") {
                S42ActorSelectionView(selectedActors: $selectedActor)
            }
        }
        .onChange(of: selectedActor) {
            print(
                "selectedActor(\(selectedActor.count)): \(selectedActor.map(\.name))"
            )
        }
        .navigationTitle("Add Movie")
        .toolbar {
            ToolbarItem(
                placement: .topBarLeading,
                content: {
                    Button(
                        "Close",
                        action: {
                            dismiss()
                        }
                    )
                }
            )

            ToolbarItem(
                placement: .topBarTrailing,
                content: {
                    Button(
                        "Save",
                        action: {
                            guard let year = year else { return }

                            let movie = S42Movie(title: title, year: year)
                            movie.actors = Array(selectedActor)

                            selectedActor.forEach { actor in
                                actor.movies.append(movie)
                                context.insert(actor)
                            }

                            context.insert(movie)

                            //Save context can be ignored 
                            do {
                                try context.save()

                            } catch {
                                print(error)
                            }
                            
                            dismiss()
                        }
                    ).disabled(!isValidForm)
                }
            )
        }
    }
}

#Preview {
    NavigationStack {
        S42AddMovieScreen().modelContainer(for: [S41Movie.self])
    }
}
