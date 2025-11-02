//
//  WelcomeViewModel.swift
//  Poup
//
//  Created by Igor on 14/02/25.
//

import Foundation
import SwiftUI
import Combine

class ContentViewModel: ObservableObject {
    @State var userName: String = ""
    @State var userSalary: String = ""
    @State var userFinancialGoal: String = ""
    @Published var showAlert: Bool = false
    
    func isValidInput() -> Bool {
          let validInput = userName.trimmingCharacters(in: .whitespaces)
          return InputValidator.isValidName(validInput)
      }
      
      func validInputName() -> String {
          let validInputName = userName.trimmingCharacters(in: .whitespaces)
          return InputValidator.isValidName(validInputName) ? validInputName : "Amigo"
      }
    
    func handleContinueButton() {
        if isValidInput() {
            // Ação quando o nome é válido
            showAlert = true
        } else {
            // Ação quando o nome é inválido
        }
    }
}
