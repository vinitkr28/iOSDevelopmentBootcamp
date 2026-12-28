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
            
            SwiftUI.Section("Filter by title"){
                TextField("Movie title", text: $movieTitle)
//                TextField("Movie title", text: $filterSelectionConfig.movieTitle)
                Button("Search") {
                    if !movieTitle.isEmptyOrWhitespace {
                        filterOption = .title(movieTitle)
                    } else {
                        filterOption = .none
                    }
                    dismiss()
                }
            }
            
            SwiftUI.Section("Filter by review count"){
                TextField("Number of reviews", value: $numberOfReviews, format: .number).keyboardType(.numberPad)
//                TextField("Number of reviews", value: $$filterSelectionConfig.numberOfReviews, format: .number).keyboardType(.numberPad)
                Button("Search") {
//                    filterOption = .reviewsCount(numberOfReviews ?? 1)
                    filterOption = .reviewsCount(numberOfReviews)
                    
                    dismiss()
                }
            }
            
            SwiftUI.Section("Filter by number of actor"){
                TextField("Number of actors", value: $numberOfActor, format: .number).keyboardType(.numberPad)
                Button("Search") {
//                    filterOption = .actorCount(numberOfActor ?? 1)
                    filterOption = .actorCount(numberOfActor)
                    
                    dismiss()
                }
            }
            
            SwiftUI.Section("Filter by genre"){
                Picker("Select a genre", selection: $genre, content: {
                    Text("Select").tag(Genre?.none)
                    ForEach(Genre.allCases) { genre in
                        Text(genre.title).tag(Optional(genre))
                    }
                })
//                .pickerStyle(.segmented)
            }.onChange(of: genre) {
//                filterOption = .genre(genre ?? .action)
                filterOption = .genre(genre)
                dismiss()
            }
            
        }.navigationTitle("Filter")
    }
}

#Preview {
    NavigationStack{
        S44FilterSelectionScreen(filterOption: .constant(.title("Batman")))}
}
