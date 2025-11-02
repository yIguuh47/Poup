//
//  UserInformationsView.swift
//  Poup
//
//  Created by Igor on 03/02/25.
//

import SwiftUI

struct UserInformationsView: View {
    @StateObject private var viewModel = ContentViewModel()
    @State private var userInputs: [String] = Array(repeating: "", count: 3)
    @State private var userName: String = ""
    let carouselItems: [CarouselItemModel] = [
        CarouselItemModel(title: "Qual sua idade?", placeholder: "Digite sua idade", validationMessageFormat: "Você tem %@ anos!"),
        CarouselItemModel(title: "Qual sua profissão?", placeholder: "Digite sua profissão", validationMessageFormat: "Você trabalha como %@!")
    ]

    var body: some View {
        ZStack {
            brackgroundView.onTapGesture {
                self.hideKeyboard()
            }.ignoresSafeArea()
            
            VStack {
                
                titleLbl
                Spacer()
                
//                WellComeLbl
//                Spacer()
                
                CarrocelCellView(
                    title: "Digite seu nome",
                    text: $viewModel.userName,
                    placeholder: "Digite seu nome:",
                    validationMessage: "Olá, \(viewModel.validInputName())!"
                )
                
                CarrocelCellView(
                    title: "Qual sua renda atual?",
                    text: $viewModel.userSalary,
                    placeholder: "Digite sua renda mensal",
                    validationMessage: ""
                )
                
                CarrocelCellView(
                    title: "Qual sua meta financeira?",
                    text: $viewModel.userSalary,
                    placeholder: "Digite um valor",
                    validationMessage: ""
                )
                                
                Spacer()
                
                continueButton
            }.padding(8)
        }
    }
}

//MARK: - BackGround
extension UserInformationsView {
    var brackgroundView: some View {
        VStack {
            LinearGradient(
                gradient:
                    Gradient(colors: [.cstmLigthWhite, .white]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .edgesIgnoringSafeArea(.all)
        }
    }
}

//MARK: - Title Label
extension UserInformationsView {
    var titleLbl: some View {
        VStack {
            Text("É um prazer telo com a gente!")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(.black)
                .padding()
        }
    }
}

extension UserInformationsView {
    var WellComeLbl: some View {
        VStack {
            Text("Para darmos inicio ao seu planejamento. Nos conte mais sobre voce")
                .defaulttitleStyle()
        }
    }
}


//MARK: - Name Label
extension UserInformationsView {
    var nameFld: some View {
        VStack(spacing: 8) {
            
            Text("Nos conte mais sobre voce:")
                .defaulttitleStyle()
            
            TextField("", text: $viewModel.userName, prompt: Text("Qual o seu nome?")
                .foregroundColor(.gray.opacity(0.4))
            )
            .defaultStyle()
            .onSubmit {
                print("Digitou: \(viewModel.userName)")
            }
            
            Text("Olá, \(viewModel.validInputName())!")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(.black)
                .padding()
        }
    }
}

//MARK: - Button
extension UserInformationsView {
    var continueButton: some View {
        VStack {
            Button(action: {
                print("Botão pressionado!")
                viewModel.handleContinueButton()
            }){
                Text("Continuar")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(viewModel.isValidInput() ? Color.green : Color.cstmLigthGray)
                    .cornerRadius(32.0)
            }
            .disabled(!viewModel.isValidInput())
            .alert(isPresented: $viewModel.showAlert) {
                Alert(
                    title: Text("Atenção!"),
                    message: Text("\(viewModel.userName) Você será direcionado para uma outra tela."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
        .padding()
    }
}

//MARK: - Preview
#Preview {
    UserInformationsView()
}
