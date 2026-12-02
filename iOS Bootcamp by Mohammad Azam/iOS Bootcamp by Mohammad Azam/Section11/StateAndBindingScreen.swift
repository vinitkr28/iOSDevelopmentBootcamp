//
//  StateAndBindingScreen.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.
//

import Combine
import SwiftUI
import Observation

// Pre iOS 17
class AppState: ObservableObject {
    @Published var isOn: Bool = false
}

@Observable
class AppState2 {
    var isOn: Bool = false
}

struct LightBulbView: View {

    @State private var isOnA: Bool = false
    @Binding var isOnB: Bool
    @Binding var isOnC: Bool

    var body: some View {
        HStack {
            VStack {
                Image(systemName: isOnA ? "lightbulb.fill" : "lightbulb")
                    .font(.largeTitle)
                    .foregroundStyle(isOnA ? .yellow : .black)
                Button(isOnA ? "ON" : "OFF") {
                    isOnA.toggle()
                }.foregroundStyle(isOnA ? .yellow : .black)
            }

            VStack {
                Image(systemName: isOnB ? "lock.fill" : "lock")
                    .font(.largeTitle)
                    .foregroundStyle(isOnB ? .yellow : .black)
                Button(isOnB ? "ON" : "OFF") {
                    isOnB.toggle()
                }
                .foregroundStyle(isOnB ? .yellow : .black)
            }
            
            WifiView(isOn: $isOnC)
            
            MappinView()
            Briefcase()
        }
    }
}

struct WifiView: View {
    @Binding var isOn: Bool
    var body: some View {
        VStack {
            Image(systemName: isOn ? "wifi.circle.fill" : "wifi.circle")
                .font(.largeTitle)
                .foregroundStyle(isOn ? .yellow : .black)
            Button(isOn ? "B-ON" : "B-OFF") {
                isOn.toggle()
            }
            .foregroundStyle(isOn ? .yellow : .black)
        }
    }
}

struct MappinView: View {
    
    @EnvironmentObject private var appState: AppState
    
    var body: some View {
        VStack {
            Image(systemName: appState.isOn ? "mappin.square.fill" : "mappin.square")
                .font(.largeTitle)
                .foregroundStyle(appState.isOn ? .yellow : .black)
            Button(appState.isOn ? "ON" : "OFF") {
                appState.isOn.toggle()
            }
            .foregroundStyle(appState.isOn ? .yellow : .black)
        }
    }
}

struct Briefcase: View {
    
    @Environment(AppState2.self) private var appState: AppState2
    
    var body: some View {
        
        @Bindable var appState = appState
        
        VStack {
            Image(systemName: appState.isOn ? "briefcase.fill" : "briefcase")
                .font(.largeTitle)
                .foregroundStyle(appState.isOn ? .yellow : .black)
            Button(appState.isOn ? "ON" : "OFF") {
                appState.isOn.toggle()
            }
            .foregroundStyle(appState.isOn ? .yellow : .black)
            Toggle("ON", isOn: $appState.isOn)
        }
    }
}

struct StateAndBindingScreen: View {
    let section: Section

    @State private var count: Int = 0

    @State private var isOnToggle: Bool = false

    @State private var name: String = ""

    @State private var friends: [String] = []

    @State private var search: String = ""

    @State private var isOnB: Bool = false
    @State private var isOnC: Bool = false
    
    @EnvironmentObject private var appState: AppState

    // Tapping the search Cancel/clear button resets `search` to "",
    // which makes this return the full list again.
    //    private var filteredFriends: [String] {
    //        search.isEmpty
    //            ? friends
    //            : friends.filter { $0.localizedCaseInsensitiveContains(search) }
    //    }

    @State private var filteredFriends: [String] = []

    var body: some View {
        VStack {
            //            HStack {
            //                Text(section.title)
            //                    .fontWeight(.semibold)
            //                Text("-")
            //                Text(section.name)
            //            }

            HStack {
                LightBulbView(isOnB: $isOnB, isOnC: $isOnC)
                    .frame(maxWidth: .infinity)
                VStack {
                    Button("-") {
                        if count > 0 {
                            count -= 1
                        }
                    }
                    .textFieldStyle(.automatic).foregroundStyle(.black).fontWeight(.heavy)
                    Text("\(count)").fontWeight(.heavy)
                    Button("+") {
                            count += 1
                        
                    }
                    //                    .background(.red)
                    .textFieldStyle(.automatic).foregroundStyle(.black).fontWeight(.heavy)

                }
                .frame(maxWidth: .infinity)
            }.frame(maxWidth: .infinity).padding([.top, .bottom], 15).overlay(
                RoundedRectangle(cornerRadius: 15.0, style: .continuous)
                    .stroke(isOnB ? Color.yellow : Color.black, lineWidth: 3)
            )

            VStack {

                Toggle(
                    isOn: $isOnToggle,
                    label: {
                        Text(isOnToggle ? "ON" : "OFF")
                            .foregroundStyle(.white)
                    }
                ).fixedSize().padding(20)
            }.frame(maxWidth: .infinity, maxHeight: .none)
                .background(isOnToggle ? .yellow : .black)

            VStack {
                TextField("Enter Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        friends.append(name)
                        filteredFriends.append(name)
                        name = ""
                    }

                List(filteredFriends, id: \.self) { friend in
                    Text(friend)
                }
                //                .listStyle(.plain)
                .searchable(text: $search)
                .onChange(of: search) {
                    if !search.isEmpty {
                        filteredFriends = friends.filter { $0.contains(search) }
                    } else {
                        filteredFriends = friends
                    }

                    //                    filteredFriends = friends.filter { $0.contains(search) }
                    //
                    //                    if filteredFriends.isEmpty {
                    //                        filteredFriends = friends
                    //                    }
                }
            }.padding([.top, .bottom], 20)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding([.leading, .trailing], 20)
        .background(.gray)
        .onAppear(perform: {
            filteredFriends = friends
        })
        .navigationTitle(section.name)
    }
}

#Preview {

    let section = Section(
        id: 11,
        title: "Section 11",
        name: "State and Binding",
        description: "SwiftUI Fundamentals: Understanding State and Binding",
        subSections: [
            "39. Introduction to @State", "40. More Examples of @State",
            "41. List and SwiftUI", "42. Filtering List Using Searchable",
            "43. Understanding and Implementing @Binding",
            "44. Understanding @EnvironmentObject (Pre iOS 17)",
            "45. Using @Environment",
        ]
    )

    NavigationStack {
//        StateAndBindingScreen(section: section).environmentObject(AppState())
        StateAndBindingScreen(section: section).environmentObject(AppState()).environment(AppState2())
//        StateAndBindingScreen(section: section).environment(AppState2())
    }
}
