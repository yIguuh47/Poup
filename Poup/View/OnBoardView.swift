//
//  OnBoardView.swift
//  Poup
//
//  Created by Igor on 03/02/25.
//

import SwiftUI

// Estado para animações
extension OnBoardView {
    enum AnimationState {
        static let initialOffset: CGFloat = -60
        static let initialOpacity: Double = 0.0
        static let btnInitialOpacity: Double = 1.0
        static let circleInitialScale: CGFloat = 1.0
    }
}

struct OnBoardView: View {
    
    @State private var welcomeLblOffset: CGFloat = AnimationState.initialOffset
    @State private var welcomeLblOpacity: Double = AnimationState.initialOpacity
    @State private var btnOpacity: Double = AnimationState.btnInitialOpacity
    @State private var titleOpacity: Double = AnimationState.initialOpacity
    @State private var circleScale: CGFloat = AnimationState.circleInitialScale
    @State private var isShowingSheet = false // Controla a exibição do modal
    @State private var isPulsing = false

    var body: some View {
        ZStack {
            brackgroundView.onTapGesture {
                self.hideKeyboard()
            }
            
            VStack {
                
                Spacer()
                welcomeLbl
                Spacer()
                WellComeImg
                WellComeLbl
                Spacer()
                continueButton
                
            }.padding(8)
            
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
        
            .sheet(isPresented: $isShowingSheet) {
                UserInformationsView()
                    .presentationDetents([.fraction(0.96), .large]) // Ocupa 82% ou tela cheia
                    .presentationDragIndicator(.hidden)
            }
    }
}

//MARK: - BackGround
extension OnBoardView {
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
extension OnBoardView {
    var welcomeLbl: some View {
        VStack {
            Text("Seja Bem Vindo")
                .titleStyle()
                .opacity(titleOpacity)

                .opacity(titleOpacity)
                .onAppear {
                    withAnimation(.fadeIn) {
                        titleOpacity = 1.0
                    }
                }
        }
    }
}

//MARK: - Wellcome Image
extension OnBoardView {
    var WellComeImg: some View {
        VStack {
            Image("WelcomeIlustration")
                .resizable()
                .scaledToFit()
                .frame(width: 320, height: 320)
                .shadow(radius: 10)
                .scaleEffect(isPulsing ? 1.02 : 1.0)
                .animation(
                    .easeInOut(duration: 0.8)
                        .repeatForever(autoreverses: true),
                    value: isPulsing
                )
                .onAppear {
                    isPulsing = true
                }
        }
    }
}

//MARK: - Wellcome Label
extension OnBoardView {
    var WellComeLbl: some View {
        VStack {
            Text("Tenha sua vida e saúde financeira em um só lugar!")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding()
                .opacity(welcomeLblOpacity)
                .offset(y: welcomeLblOffset)
                .onAppear {
                    withAnimation(.easeOut(duration: 0.8).delay(0.4)) {
                        welcomeLblOpacity = 1.0
                        welcomeLblOffset = 0
                    }
                }
        }
    }
}

//MARK: - Button
extension OnBoardView {
    var continueButton: some View {
        ZStack {
            AnimatedButton(action: {
                print("Botão pressionado!")
                isShowingSheet = true // Mostra o modal
            }, text: "Vamos lá!")
        }
        .padding()
    }
}

//MARK: - Preview
#Preview {
    OnBoardView()
}
