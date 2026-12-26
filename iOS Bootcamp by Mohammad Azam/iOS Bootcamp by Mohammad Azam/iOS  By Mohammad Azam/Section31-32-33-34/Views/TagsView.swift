//
//  TagsView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 21/12/26.
//

import CoreData
import SwiftUI

struct TagsView: View {

    @FetchRequest(sortDescriptors: []) private var tags: FetchedResults<Tag>
    @Binding var selectedTags: Set<Tag>

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(tags) { tag in
                    Text(tag.name ?? "")
                        .padding(10)
                        .background(selectedTags.contains(tag) ? .blue : .gray)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 16.0,
                                style: .continuous
                            )
                        ).onTapGesture {
                            if selectedTags.contains(tag) {
                                selectedTags.remove(tag)
                            } else {
                                selectedTags.insert(tag)
                            }
                        }
                }
            }.foregroundStyle(.white)
        }
    }
}

struct TagViewContainer: View {
    @State private var selectedTags: Set<Tag> = []

    var body: some View {
        TagsView(selectedTags: $selectedTags).environment(
            \.managedObjectContext,
            CoreDataProviderSection31.preview.context
        )
    }
}

#Preview {
    TagViewContainer()
}
