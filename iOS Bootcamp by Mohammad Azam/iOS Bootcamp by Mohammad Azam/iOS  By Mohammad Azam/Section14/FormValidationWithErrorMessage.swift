//
//  Sec14.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//

import SwiftUI

struct FormValidationWithErrorMessage: View {
    let title: String

    @State private var email: String = ""
    @State private var password: String = ""

    var isFormValid: Bool {
        return !email.isEmpty && !password.isEmpty && email.isValidEmail
    }

    var body: some View {
        Form {
            TextField("Email", text: $email)
            SecureField("Password", text: $password)
            Button("Login") {

            }.disabled(!isFormValid)
        }.navigationTitle(title)
    }
}

#Preview {
    NavigationStack {
        FormValidationWithErrorMessage(
            title: "Form Validation With Error Message"
        )
    }
}
