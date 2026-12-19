//
//  ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 02/12/26.
//

import SwiftUI

struct ContentView: View {

    let title: String

    // First row: topic/content list. Second row: runnable samples/demos.
    let columnHeaders: [String] = ["Topic", "Demo"]

    var body: some View {
        List(columnHeaders, id: \.self) { header in
            NavigationLink(value: header) {
                HStack(spacing: 10) {
                    // Small accent icon to give each row some visual weight
                    Image(systemName: "book.closed.fill")
                        .font(.footnote)
                        .foregroundStyle(.tint)
                        .frame(width: 26, height: 26)
                        .background(.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))

                    Text(header.capitalized)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                .padding(.vertical, 2)
            }
        }
        .listStyle(.insetGrouped)
        .contentMargins(.top, 0, for: .scrollContent)
        .navigationTitle("iOS Development")
        .navigationBarTitleDisplayMode(.inline)
//        .toolbar {
//            // Colored title: same inline size, with an indigo-to-purple gradient
//            ToolbarItem(placement: .principal) {
//                Text("Contents")
//                    .font(.headline)
//                    .fontWeight(.bold)
//                    .foregroundStyle(
//                        LinearGradient(
//                            colors: [.indigo, .purple],
//                            startPoint: .leading,
//                            endPoint: .trailing
//                        )
//                    )
//                    .accessibilityAddTraits(.isHeader)
//            }
//        }
            .navigationDestination(for: String.self) {
                c in
                SectionsScreen(title: "Sections")
            }
    }
}

#Preview {
    
    @Previewable @StateObject var appState = AppState()
    @Previewable @State var appState2 = AppState2()

    NavigationStack {
        ContentView(title: "")
    }// Must be on the stack so navigationDestination views inherit it
    .environmentObject(appState)
    .environment(appState2)
}
