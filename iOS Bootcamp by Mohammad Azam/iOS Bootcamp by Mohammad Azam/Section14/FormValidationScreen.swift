//
//  Sec14.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

// Dedicated Hashable type so the destination is registered by value and does not
// clash with the String destination already registered by SectionsScreen.
struct FormValidationSubSection: Hashable {
    let title: String
}

struct FormValidationScreen: View {

    let title: String
    let section: Section
    
    var body: some View {
        List(section.subSections, id: \.self){ subSection in
            NavigationLink(value: FormValidationSubSection(title: subSection)) {
                Text(subSection)
            }
        }.navigationTitle(title)
            .navigationDestination(for: FormValidationSubSection.self) { subSection in
                switch String(subSection.title.prefix(2)) {
                case "59": SimpleFormValidation(title: subSection.title)
                case "60": FormValidationWithErrorMessage(title: subSection.title)
                case "61": FormValidationWithViewModel(title: subSection.title)
                case "62": FormValidationWithSummaryMessage(title: subSection.title)
                default: Text("No Screen for \(subSection.title)")
                }
            }
    }
}

#Preview {
    let section = Section(
        id: 14,
        title: "Section 14",
        name: "MV Pattern: Validation",
        description: "MV Pattern: Validation",
        subSections: [
            "59. Simple Form Validation",
            "60. Form Validation with Error Messages and LoginFormError",
            "61. Form Validation with View Model",
            "62. Form Validation with Summary Messages",
        ]
    )
    
    NavigationStack{
        FormValidationScreen(title: "", section: section)}
}



/*
 
 struct FormValidationScreen: View {

     let title: String
     let section: Section
     
     var body: some View {
         List(section.subSections, id: \.self){ subSection in
             // Not value-based: ContentView already registers a String destination
             // (SectionsScreen) that would take precedence over one declared here.
             NavigationLink {
                 destination(for: subSection)
             } label: {
                 Text(subSection)
             }
         }.navigationTitle(title)
     }

     @ViewBuilder
     private func destination(for subSection: String) -> some View {
         switch String(subSection.prefix(2)) {
         case "59": SimpleFormValidation(title: "")
         case "60": FormValidationWithErrorMessage()
         case "61": FormValidationWithViewModel()
         case "62": FormValidationWithSummaryMessage()
         default: Text(subSection)
         }
     }
 }
 */


/*
 
 struct FormValidationSubSection: Identifiable, Hashable {
     let id: Int
     let title: String
 }

 struct FormValidationScreen: View {

     let title: String
     let section: Section

     // "59. Simple Form Validation" -> id: 59, title: "59. Simple Form Validation"
     private var subSections: [FormValidationSubSection] {
         section.subSections.compactMap { subSection in
             guard let id = Int(subSection.prefix(2)) else { return nil }
             return FormValidationSubSection(id: id, title: subSection)
         }
     }

     var body: some View {
         List(subSections) { subSection in
             NavigationLink(value: subSection) {
                 Text(subSection.title)
             }
         }
         .navigationTitle(title)
         .navigationDestination(for: FormValidationSubSection.self) { subSection in
             switch subSection.id {
             case 59: SimpleFormValidation(title: "")
             case 60: FormValidationWithErrorMessage()
             case 61: FormValidationWithViewModel()
             case 62: FormValidationWithSummaryMessage()
             default: Text(subSection.title)
             }
         }
     }
 }
 */
