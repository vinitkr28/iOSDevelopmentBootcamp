//
//  ValidationSummeryView.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 04/12/26.
//

import SwiftUI

struct ValidationSummeryView: View {

    let errors: [LocalizedError]
    var body: some View {
        ForEach(errors, id: \.id) { error in
            Text(error.localizedDescription)
        }
    }
}

#Preview {
    ValidationSummeryView(errors: [])
}
