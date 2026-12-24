//
//  AddMovieScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 24/12/26.
//

import SwiftData
import SwiftUI

struct AddMovieScreen: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var title: String = ""
    @State private var year: Int?

    private var isValidForm: Bool {
        !title.isEmptyOrWhitespace && year != nil
    }

    var body: some View {
        Form {
            TextField("Title", text: $title)
            TextField("Year", value: $year, format: .number).keyboardType(
                .numberPad
            )
        }.toolbar {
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

                            let movie = Section39Movie(title: title, year: year)

                            context.insert(movie)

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
        .navigationTitle("Add Movie")
    }
}

#Preview {
    NavigationStack {
        AddMovieScreen().modelContainer(for: [Section39Movie.self])
    }
}
