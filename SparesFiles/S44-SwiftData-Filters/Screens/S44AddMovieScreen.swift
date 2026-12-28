//
//  AddMovieScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct S44AddMovieScreen: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var title: String = ""
    @State private var year: Int?
    @State private var selectedActor: Set<S44Actor> = []
    @State private var genre: Genre = .action

    private var isValidForm: Bool {
        !title.isEmptyOrWhitespace && year != nil && !selectedActor.isEmpty
    }

    /// The picker works with an optional; a movie always keeps a genre.
    private var genreSelection: Binding<Genre?> {
        Binding(
            get: { genre },
            set: { newValue in
                if let newValue { genre = newValue }
            }
        )
    }

    var body: some View {
        Form {
            SwiftUI.Section {
                S44GenrePicker(selection: genreSelection)
            } header: {
                S44SectionHeader(title: "Genre", systemImage: "theatermasks.fill")
            }
            .listRowBackground(Color.clear)
            .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))

            SwiftUI.Section {
                TextField("Title", text: $title)
                    .listRowBackground(S44Theme.formRow)
                TextField("Year", value: $year, format: .number.grouping(.never))
                    .keyboardType(.numberPad)
                    .listRowBackground(S44Theme.formRow)
            } header: {
                S44SectionHeader(title: "Details", systemImage: "film.fill")
            }

            SwiftUI.Section {
                S44ActorSelectionView(selectedActors: $selectedActor)
                    .padding()
//                    .frame(height: 170) // ~3.5 rows; the list scrolls inside
                    .listRowInsets(EdgeInsets())
            } header: {
                S44SectionHeader(
                    title: "Select Actors (\(selectedActor.count))",
                    systemImage: "person.2.fill"
                )
            }
        }
        .scrollContentBackground(.hidden)
        .background(S44Background())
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

                            let movie = S44Movie(title: title, year: year, genre: genre)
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
                    )
                    .fontWeight(.bold)
                    .disabled(!isValidForm)
                }
            )
        }
    }
}

#Preview {
    // In-memory container seeded with sample actors so there is something to select.
    let container = try! ModelContainer(
        for: S44Movie.self, S44Actor.self, S44Review.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    ["Tom Hanks", "Meryl Streep", "Denzel Washington", "Cate Blanchett", "Leonardo DiCaprio"]
        .forEach { container.mainContext.insert(S44Actor(name: $0)) }

    return NavigationStack {
        S44AddMovieScreen()
    }
    .modelContainer(container)
}

//#Preview{
//    NavigationStack {
//        S44AddMovieScreen().modelContainer(for: [S44Movie.self])
//    }
//}
