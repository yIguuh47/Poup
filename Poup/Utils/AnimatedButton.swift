//
//  AnimatedButtonView.swift
//  Poup
//
//  Created by Igor on 03/03/25.
//

import SwiftUI

struct AnimatedButton: View {
    let action: () -> Void
    let text: String
    
    @State private var circleScale: CGFloat = 1.0
    @State private var btnOpacity: Double = 1.0
    
    var body: some View {
        ZStack {
            Button(action: action) {
                Text(text)
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(Color.green)
                    .cornerRadius(25.0)
            }
            
            RoundedRectangle(cornerRadius: 50)
                .stroke(Color.green.opacity(0.4), lineWidth: 3)
                .frame(width: 200, height: 60)
                .scaleEffect(circleScale)
                .opacity(btnOpacity)
                .animation(
                    .easeOut(duration: 1.2).repeatForever(autoreverses: false),
                    value: circleScale
                )
                .onAppear {
                    circleScale = 1.3
                    btnOpacity = 0.0
                }
        }
    }
}

//MARK: - Preview
//#Preview {
//    AnimatedButton(action: <#() -> Void#>, text: "Bota")
//}
