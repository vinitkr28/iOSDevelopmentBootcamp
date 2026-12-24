//
//  FilterScreen.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 22/12/26.
//

import CoreData
import SwiftUI

struct FilterScreen: View {
    @Environment(\.managedObjectContext) private var context
    @State private var selectedTags: Set<Tag> = []

    @FetchRequest(sortDescriptors: []) private var expenses:
        FetchedResults<Expense>
    @State private var filteredExpenses: [Expense] = []

    @State private var startPrice: Double?
    @State private var endPrice: Double?

    @State private var title: String = ""

    @State private var startDate = Date()
    @State private var endDate = Date()

    @State private var selectedSortOption: SortOptions2? = nil
    @State private var selectedSortDirection: SortDirection = .asc
    
    @State private var selectedFilterOption: FilterOption? = nil
    
    private enum FilterOption: Identifiable, Equatable {
        
        case none
        case byTags(Set<Tag>)
        case byPriceRange(minPrice: Double, maxPrice: Double)
        case byTitle(String)
        case byDate(startDate: Date, endDate: Date)
        
        var id: String {
            switch self {
            case .byTags:
                return "tags"
            case .byPriceRange:
                return "priceRange"
            case .byTitle:
                return "title"
            case .byDate:
                return "date"
            case .none:
                return "none"
        
            }
        }
    }

    private enum SortDirection: CaseIterable, Identifiable {
        case asc
        case desc

        var id: SortDirection { return self }

        var title: String {
            switch self {
            case .asc:
                return "Ascending"
            case .desc:
                return "Descending"
            }
        }
    }

    private enum SortOptions: CaseIterable, Identifiable {
        case title
        case date

        var id: SortOptions {
            return self
        }

        var title: String {
            switch self {
            case .title:
                return "Title"
            case .date:
                return "Date"
            }
        }

        var key: String {
            switch self {
            case .title:
                return "title"
            case .date:
                return "dateCreated"
            }
        }
    }
    
    private enum SortOptions2: String, CaseIterable, Identifiable {
        case title = "title"
        case date = "dateCreated"

        var id: SortOptions2 {
            return self
        }

        var title: String {
            switch self {
            case .title:
                return "Title"
            case .date:
                return "Date"
            }
        }

        var key: String {
            return rawValue
        }
    }

    private func filterTags() {
        //        if selectedTags.isEmpty { return }

        let selectedTagNames = selectedTags.map { $0.name }

        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "ANY tags.name IN %@",
            selectedTagNames
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func showAll() {
        selectedTags = []
        filteredExpenses = expenses.map { $0 }

        /*
        let request = Tag.fetchRequest()
        request.predicate = NSPredicate(format: "expenses.@count > 0")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Tag.name, ascending: true)]

        do {
            let tags = try context.fetch(request)
            selectedTags = Set(tags)
        } catch {
            print(error)
        }
         */
    }

    private func filterByPrice() {
        guard let startPrice = startPrice, let endPrice = endPrice else {
            return
        }

        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "amount >= %@ AND amount <= %@",
            NSNumber(value: startPrice),
            NSNumber(value: endPrice)
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func filterByDate() {
        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "dateCreated >= %@ AND dateCreated <= %@",
            startDate as NSDate,
            endDate as NSDate
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }
    
    private func performFilter() {
        guard let selectedFilterOption = selectedFilterOption else { return }
        
        let request = Expense.fetchRequest()
        
        switch selectedFilterOption {
        case .none:
            request.predicate = NSPredicate(value: true)
        case .byTags(let tags):
            let tagName = tags.map{ $0.name }
            request.predicate = NSPredicate(format: "ANY tags.name IN %@", tagName)
        case .byPriceRange(let minPrice, let maxPrice):
            request.predicate = NSPredicate(
                format: "amount >= %@ AND amount <= %@",
                NSNumber(value: minPrice),
                NSNumber(value: maxPrice)
            )
        case .byTitle(let title):
            request.predicate = NSPredicate(
                format: "title BEGINSWITH[cd] %@",
                title
            )
        case .byDate(let startDate, let endDate):
            request.predicate = NSPredicate(
                format: "dateCreated >= %@ AND dateCreated <= %@",
                startDate as NSDate,
                endDate as NSDate
            )
        }
        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func filterByTitle() {
        let request = Expense.fetchRequest()
        //        request.predicate = NSPredicate(format: "title BEGINSWITH %@", title)
        request.predicate = NSPredicate(
            format: "title BEGINSWITH[cd] %@",
            title
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func performSort() {
        guard let sortOption = selectedSortOption else { return }

        let request = Expense.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(
                key: sortOption.key,
                ascending: selectedSortDirection == .asc ? true : false
            )
        ]

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    var body: some View {
        //        VStack(alignment: .leading, spacing: 20) {
        List {

            SwiftUI.Section("Sort") {
                Picker("Sort Options", selection: $selectedSortOption) {
                    Text("Select").tag(SortOptions2?(nil))
                    ForEach(SortOptions2.allCases) { option in
                        //                        Text(option.title).tag(option)
                        Text(option.title).tag(Optional(option))
                    }
                }
                //                .onChange(of: selectedSortOption) {
                //                    performSort()
                //                }

                Picker("Sort Direction", selection: $selectedSortDirection) {
                    //                    Text("Select").tag(Optional<SortDirection>(nil))
                    ForEach(SortDirection.allCases) { option in
                        Text(option.title).tag(option)
                        //                        Text(option.title).tag(Optional(option))
                    }
                }
                Button("Sort") {
                    performSort()
                }.buttonStyle(.borderless)
            }

            SwiftUI.Section("Filter by Tags") {
                TagsView(selectedTags: $selectedTags)
                    .onChange(of: selectedTags, {
                        selectedFilterOption = .byTags(selectedTags)
                    })
            }

            SwiftUI.Section("Filter by Price") {
                TextField("Select price", value: $startPrice, format: .number)
                TextField("End price", value: $endPrice, format: .number)
                Button("Search") {
                    guard let startPrice = startPrice, let endPrice = endPrice else { return }
                    selectedFilterOption = .byPriceRange(minPrice: startPrice, maxPrice: endPrice)
                }
            }

            SwiftUI.Section("Filter by Title") {
                TextField("Title", text: $title)
                Button(
                    action: {
                        selectedFilterOption = .byTitle(title)
                    },
                    label: {
                        Text("Search")
                    }
                )
            }
            SwiftUI.Section("Filter by date") {
                DatePicker(
                    "Start date",
                    selection: $startDate,
                    displayedComponents: .date
                )
                DatePicker(
                    "End date",
                    selection: $endDate,
                    displayedComponents: .date
                )
                Button("Search") {
//                    filterByDate()
                    selectedFilterOption = .byDate(startDate: startDate, endDate: endDate)
                }
            }

            //            List(filteredExpenses) { expenses in
            //                ExpenseCellView(expense: expenses)
            //            }

            SwiftUI.Section("Expenses") {
                ForEach(filteredExpenses) { expenses in
                    ExpenseCellView(expense: expenses)
                }
            }

            //            Spacer()
            HStack {
                Spacer()
//                Button("Show All", action: showAll)
                Button("Show All", action: {
                    selectedFilterOption = FilterOption.none
                })
                Spacer()
            }
        }.onChange(of: selectedFilterOption, performFilter)
        .navigationTitle("Filter")
    }
}

struct FilterScreen2: View {
    @Environment(\.managedObjectContext) private var context
    @State private var selectedTags: Set<Tag> = []

    @FetchRequest(sortDescriptors: []) private var expenses:
        FetchedResults<Expense>
    @State private var filteredExpenses: [Expense] = []

    @State private var startPrice: Double?
    @State private var endPrice: Double?

    @State private var title: String = ""

    @State private var startDate = Date()
    @State private var endDate = Date()

    @State private var selectedSortOption: SortOptions? = nil
    @State private var selectedSortDirection: SortDirection = .asc

    private enum SortDirection: CaseIterable, Identifiable {
        case asc
        case desc

        var id: SortDirection { return self }

        var title: String {
            switch self {
            case .asc:
                return "Ascending"
            case .desc:
                return "Descending"
            }
        }
    }

    private enum SortOptions: CaseIterable, Identifiable {
        case title
        case date

        var id: SortOptions {
            return self
        }

        var title: String {
            switch self {
            case .title:
                return "Title"
            case .date:
                return "Date"
            }
        }

        var key: String {
            switch self {
            case .title:
                return "title"
            case .date:
                return "dateCreated"
            }
        }
    }

    private func filterTags() {
        //        if selectedTags.isEmpty { return }

        let selectedTagNames = selectedTags.map { $0.name }

        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "ANY tags.name IN %@",
            selectedTagNames
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func showAll() {
        selectedTags = []
        filteredExpenses = expenses.map { $0 }

        /*
        let request = Tag.fetchRequest()
        request.predicate = NSPredicate(format: "expenses.@count > 0")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Tag.name, ascending: true)]

        do {
            let tags = try context.fetch(request)
            selectedTags = Set(tags)
        } catch {
            print(error)
        }
         */
    }

    private func filterByPrice() {
        guard let startPrice = startPrice, let endPrice = endPrice else {
            return
        }

        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "amount >= %@ AND amount <= %@",
            NSNumber(value: startPrice),
            NSNumber(value: endPrice)
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func filterByDate() {
        let request = Expense.fetchRequest()
        request.predicate = NSPredicate(
            format: "dateCreated >= %@ AND dateCreated <= %@",
            startDate as NSDate,
            endDate as NSDate
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func filterByTitle() {
        let request = Expense.fetchRequest()
        //        request.predicate = NSPredicate(format: "title BEGINSWITH %@", title)
        request.predicate = NSPredicate(
            format: "title BEGINSWITH[cd] %@",
            title
        )

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    private func performSort() {
        guard let sortOption = selectedSortOption else { return }

        let request = Expense.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(
                key: sortOption.key,
                ascending: selectedSortDirection == .asc ? true : false
            )
        ]

        do {
            filteredExpenses = try context.fetch(request)
        } catch {
            print(error)
        }
    }

    var body: some View {
        //        VStack(alignment: .leading, spacing: 20) {
        List {

            SwiftUI.Section("Sort") {
                Picker("Sort Options", selection: $selectedSortOption) {
                    Text("Select").tag(SortOptions?(nil))
                    ForEach(SortOptions.allCases) { option in
                        //                        Text(option.title).tag(option)
                        Text(option.title).tag(Optional(option))
                    }
                }
                //                .onChange(of: selectedSortOption) {
                //                    performSort()
                //                }

                Picker("Sort Direction", selection: $selectedSortDirection) {
                    //                    Text("Select").tag(Optional<SortDirection>(nil))
                    ForEach(SortDirection.allCases) { option in
                        Text(option.title).tag(option)
                        //                        Text(option.title).tag(Optional(option))
                    }
                }
                Button("Sort") {
                    performSort()
                }.buttonStyle(.borderless)
            }

            SwiftUI.Section("Filter by Tags") {
                TagsView(selectedTags: $selectedTags)
                    .onChange(of: selectedTags, filterTags)
            }

            SwiftUI.Section("Filter by Price") {
                TextField("Select price", value: $startPrice, format: .number)
                TextField("End price", value: $endPrice, format: .number)
                Button("Search") {
                    filterByPrice()
                }
            }

            SwiftUI.Section("Filter by Title") {
                TextField("Title", text: $title)
                Button(
                    action: filterByTitle,
                    label: {
                        Text("Search")
                    }
                )
            }
            SwiftUI.Section("Filter by date") {
                DatePicker(
                    "Start date",
                    selection: $startDate,
                    displayedComponents: .date
                )
                DatePicker(
                    "End date",
                    selection: $endDate,
                    displayedComponents: .date
                )
                Button("Search") {
                    filterByDate()
                }
            }

            //            List(filteredExpenses) { expenses in
            //                ExpenseCellView(expense: expenses)
            //            }

            SwiftUI.Section("Expenses") {
                ForEach(filteredExpenses) { expenses in
                    ExpenseCellView(expense: expenses)
                }
            }

            //            Spacer()
            HStack {
                Spacer()
                Button("Show All", action: showAll)
                Spacer()
            }
        }
        .navigationTitle("Filter")
    }
}

#Preview {
    NavigationStack {
        FilterScreen()
            .environment(
                \.managedObjectContext,
                CoreDataProviderSection31.preview.context
            )
    }
}
