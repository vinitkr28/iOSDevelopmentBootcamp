//
//  String+Extensions.swift
//  iOS Bootcamp by Mohammad Azam
//
//  Created by Vinit Kumar on 03/12/26.
//
// In the Identifier and Type -> Target Membership => include iOS Bootcamp by Mohammad Azam E2EUITests

import Foundation

extension String {
    var isValidEmail: Bool {
        let emailRegEx = #"^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$"#
        let predicate = NSPredicate(format: "SELF MATCHES[c] %@", emailRegEx)
        return predicate.evaluate(with: self)
    }

    var isNumeric: Bool {
        Double(self) != nil
    }

    var isNotEmpty: Bool {
        !self.isEmpty
    }

    func isLessThan(_ number: Double) -> Bool {
        if !self.isNumeric {
            return false
        }

        guard let value = Double(self) else {
            return false
        }

        return value < number
    }

    var urlEncoded: String? {
        return addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
    }

    var isEmptyOrWhitespace: Bool {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
