/*
 
 Created  on 27/12/26.
 */



import SwiftUI

enum FilterOptionS44 {
    case title(String)
//    case reviewsCount(Int)
    case reviewsCount(Int?)
    case actorCount(Int?)
//    case genre(Genre)
    case genre(Genre?)
    case none
}

struct S44FilterSelectionScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var movieTitle: String = ""
    @State private var numberOfReviews: Int?
    @State private var numberOfActor: Int?
    @State private var genre: Genre?
    
    @Binding var filterOption: FilterOptionS44
    
//    @Binding var filterSelectionConfig: FilterSelectionConfig
    //Now all the places we need to use this
    
    /*
    init(filterOption: Binding<FilterOption>) {
        _filterOption = filterOption
        // Pre-fill the text field when a title filter is already applied
        if case .title(let movTitle) = filterOption.wrappedValue {
            _movieTitle = State(initialValue: movTitle)
        }
    }
     */
    
    init(filterOption: Binding<FilterOptionS44>) {
        _filterOption = filterOption
        
        // Switch on the wrapped value, not the Binding itself
        switch filterOption.wrappedValue {
        case .title(let movTitle):
            _movieTitle = State(initialValue: movTitle)
        case .reviewsCount(let reviewCount):
            _numberOfReviews = State(initialValue: reviewCount)
        case .actorCount(let actorCount):
            _numberOfActor = State(initialValue: actorCount)
        case .genre(let genre):
            _genre = State(initialValue: genre)
        case .none:
            break
        }
    }
    
    var body: some View {
        Form {
            
            SwiftUI.Section {
                TextField("Movie title", text: $movieTitle)
                    .listRowBackground(S44Theme.formRow)
//                TextField("Movie title", text: $filterSelectionConfig.movieTitle)
                Button {
                    if !movieTitle.isEmptyOrWhitespace {
                        filterOption = .title(movieTitle)
                    } else {
                        filterOption = .none
                    }
                    dismiss()
                } label: {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .buttonStyle(S44GradientButtonStyle())
                .listRowBackground(Color.clear)
            } header: {
                S44SectionHeader(title: "Filter by title", systemImage: "textformat")
            }
            
            SwiftUI.Section {
                TextField("Number of reviews", value: $numberOfReviews, format: .number)
                    .keyboardType(.numberPad)
                    .listRowBackground(S44Theme.formRow)
//                TextField("Number of reviews", value: $$filterSelectionConfig.numberOfReviews, format: .number).keyboardType(.numberPad)
                Button {
//                    filterOption = .reviewsCount(numberOfReviews ?? 1)
                    filterOption = .reviewsCount(numberOfReviews)
                    
                    dismiss()
                } label: {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .buttonStyle(S44GradientButtonStyle(gradient: Genre.action.gradient))
                .listRowBackground(Color.clear)
            } header: {
                S44SectionHeader(title: "Filter by review count", systemImage: "text.bubble.fill")
            }
            
            SwiftUI.Section {
                TextField("Number of actors", value: $numberOfActor, format: .number)
                    .keyboardType(.numberPad)
                    .listRowBackground(S44Theme.formRow)
                Button {
//                    filterOption = .actorCount(numberOfActor ?? 1)
                    filterOption = .actorCount(numberOfActor)
                    
                    dismiss()
                } label: {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .buttonStyle(S44GradientButtonStyle(gradient: Genre.friction.gradient))
                .listRowBackground(Color.clear)
            } header: {
                S44SectionHeader(title: "Filter by number of actors", systemImage: "person.2.fill")
            }
            
            SwiftUI.Section {
                S44GenrePicker(selection: $genre)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))
            } header: {
                S44SectionHeader(title: "Filter by genre", systemImage: "theatermasks.fill")
            } footer: {
                Text("Choosing a genre applies the filter right away.")
            }
            .onChange(of: genre) {
//                filterOption = .genre(genre ?? .action)
                filterOption = .genre(genre)
                dismiss()
            }
            
        }
        .scrollContentBackground(.hidden)
        .background(S44Background())
        .navigationTitle("Filter")
    }
}

#Preview {
    NavigationStack{
        S44FilterSelectionScreen(filterOption: .constant(.title("Batman")))}
}
