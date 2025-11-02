//
//  InputValidation.swift
//  Poup
//
//  Created by Igor on 14/02/25.
//

import Foundation

struct InputValidator {
    static let nameRegex = "\\p{L}{2,}"

    static func isValidName(_ inputName: String?) -> Bool {
        guard let inputNameValid = inputName?.trimmingCharacters(in: .whitespaces) else {
            return false
        }
        return regexMatch(inputNameValid, regexPattern: nameRegex)
    }

    static func regexMatch(_ input: String, regexPattern: String) -> Bool {
        let regex = try! NSRegularExpression(pattern: regexPattern, options: [])
        let range = NSRange(location: 0, length: input.utf16.count)
        return regex.firstMatch(in: input, options: [], range: range) != nil
    }
}
