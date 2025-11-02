//
//  CarrocelCell.swift
//  Poup
//
//  Created by Igor on 04/04/25.
//

import Foundation

import SwiftUI

struct CarrocelCellView: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    let validationMessage: String?

    var body: some View {
        VStack(spacing: 8) {
            // Título do campo
            Text(title)
                .font(.system(size: 18, weight: .regular))
                .multilineTextAlignment(.leading)
                .foregroundStyle(.gray)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 16)
            
            // Campo de entrada
            TextField("", text: $text, prompt: Text(placeholder)
                .foregroundColor(.gray.opacity(0.4)))
                .defaultStyle()
                .onSubmit {
                    print("Digitou: \(text)")
                }

            // Mensagem de validação (se houver)
            if let validationMessage = validationMessage {
                Text(validationMessage)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(.black)
                    .padding()
            }
        }            
    }
}

//MARK: - Preview
#Preview {
    CarrocelCellView(
        title: "Nos conte mais sobre voce:",
        text: .constant("Qual o seu nome?"),
        placeholder: "Digite seu nome",
        validationMessage: "Olá, Amigo!"
    )
    .background(Color.gray.opacity(0.1))
}
