//
//  SectionNotFoundView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftUI

struct SectionNotFoundView: View {
    let section: Section

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ContentUnavailableView(
                    "\(section.title) \(section.name)",
                    systemImage: "hammer.fill",
                    description: Text(section.description)
                )

                if !section.subSections.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(section.subSections, id: \.self) { subSection in
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Image(systemName: "hand.point.right.fill")
                                Text(subSection)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.fill.tertiary, in: RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
//        .navigationTitle(section.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
