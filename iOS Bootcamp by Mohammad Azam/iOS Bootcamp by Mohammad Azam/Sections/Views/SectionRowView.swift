//
//  SectionRowView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 25/12/26.
//

import SwiftUI

struct SectionRowView: View {
    let section: Section
    let color: Color
    
    init(section: Section, color: Color) {
        self.section = section
        self.color = color
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(section.title.replacingOccurrences(of: ".", with: ""))
                .font(.footnote.weight(.bold).monospacedDigit())
                .foregroundStyle(.white)
                .minimumScaleFactor(0.6)
                .lineLimit(1)
                .padding(.horizontal, 6)
                .frame(minWidth: 36, minHeight: 36)
                .background(color.gradient, in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(section.name)
                    .font(.headline)
                if !section.description.isEmpty {
                    Text(section.description)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }
        }
        .padding(.vertical, 4)
    }
}
