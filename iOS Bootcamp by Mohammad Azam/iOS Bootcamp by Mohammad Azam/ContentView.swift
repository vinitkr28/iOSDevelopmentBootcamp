//
//  ContentView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 02/12/26.
//

import SwiftUI

struct ContentView: View {

    let title: String

    let ccc: [String] = ["one", "two"]

    var body: some View {
        List(ccc, id: \.self) { cc in
            NavigationLink(value: cc) {
                HStack(spacing: 10) {
                    // Small accent icon to give each row some visual weight
                    Image(systemName: "book.closed.fill")
                        .font(.footnote)
                        .foregroundStyle(.tint)
                        .frame(width: 26, height: 26)
                        .background(.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))

                    Text(cc.capitalized)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                .padding(.vertical, 2)
            }
        }
        .listStyle(.insetGrouped)
        .contentMargins(.top, 0, for: .scrollContent)
        .navigationTitle("Contents")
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
