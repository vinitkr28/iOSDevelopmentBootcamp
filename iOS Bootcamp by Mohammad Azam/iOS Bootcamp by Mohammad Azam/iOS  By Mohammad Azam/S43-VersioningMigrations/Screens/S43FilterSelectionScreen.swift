/*
 
 Created  on 27/12/26.
 */



import SwiftUI

enum FilterOptionS43 {
    case title(String)
//    case reviewsCount(Int)
    case reviewsCount(Int?)
    case none
}

struct S43FilterSelectionScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var movieTitle: String = ""
    @State private var numberOfReviews: Int?
    
    @Binding var filterOption: FilterOptionS43
    
    /*
    init(filterOption: Binding<FilterOption>) {
        _filterOption = filterOption
        // Pre-fill the text field when a title filter is already applied
        if case .title(let movTitle) = filterOption.wrappedValue {
            _movieTitle = State(initialValue: movTitle)
        }
    }
     */
    
    init(filterOption: Binding<FilterOptionS43>) {
        _filterOption = filterOption
        
        // Switch on the wrapped value, not the Binding itself
        switch filterOption.wrappedValue {
        case .title(let movTitle):
            _movieTitle = State(initialValue: movTitle)
        case .reviewsCount(let reviewCount):
            _numberOfReviews = State(initialValue: reviewCount)
        case .none:
            break
        }
    }
    
    var body: some View {
        Form {
            
            SwiftUI.Section("Filter by title"){
                TextField("Movie title", text: $movieTitle)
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
                Button("Search") {
//                    filterOption = .reviewsCount(numberOfReviews ?? 1)
                    filterOption = .reviewsCount(numberOfReviews)
                    
                    dismiss()
                }
            }
            
        }.navigationTitle("Filter")
    }
}

#Preview {
    NavigationStack{
        S43FilterSelectionScreen(filterOption: .constant(.title("Batman")))}
}
