//
//  Styles.swift
//  Poup
//
//  Created by Igor on 03/03/25.
//

import SwiftUI
//MARK: - Animate's
extension Animation {
    static let fadeIn = Animation.easeIn(duration: 0.8)
    static let moveAndFade = Animation.easeOut(duration: 0.8).delay(0.4)
}

//MARK: - TextStyle's
extension Text {
    func titleStyle() -> some View {
        self.font(.system(size: 32, weight: .bold))
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
            .padding()
    }
    
    func subtitleStyle() -> some View {
        self.font(.system(size: 24, weight: .medium))
            .multilineTextAlignment(.center)
            .foregroundStyle(.gray)
            .padding()
    }
    
    func defaulttitleStyle() -> some View {
        self.font(.system(size: 22, weight: .regular))
            .multilineTextAlignment(.center)
            .foregroundStyle(.gray)
            .padding()
    }
}
//MARK: - TextStyle's
extension TextField {
    func defaultStyle() -> some View {
        self.font(.system(size: 24, weight: .medium))
            .foregroundColor(.gray)
            .padding()
            .frame(height: 58)
            .background(Color.white)
            .cornerRadius(32)
    }
}
