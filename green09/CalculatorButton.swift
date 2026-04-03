//
//  CalculatorButton.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//

import SwiftUI

struct CalculatorButton: View {
    let title: String
    let action: () -> Void
    
    private let colorOperator = Color(hex: "FF9EB5")
    private let colorAction   = Color(hex: "FFC4D1")
    private let colorNumber   = Color.white
    
    private let textColorOperator = Color.white
    private let textColorNumber   = Color(hex: "D88598")
    
    var body: some View {
        Button(action: {
          
            let isHeavy = ["÷","×","−","+","=","C","±","%"].contains(title)
            isHeavy ? HapticFeedback.medium() : HapticFeedback.light()
            action()
        }) {
            Text(title)
                .font(.system(size: 24, weight: .semibold, design: .rounded))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(buttonColor)
                .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(ScaleButtonStyle())
    }
    
    private var buttonColor: Color {
        switch title {
        case "÷","×","−","+","=": return colorOperator
        case "C","±","%":        return colorAction
        default:                 return colorNumber
        }
    }
    
    private var textColor: Color {
        switch title {
        case "÷","×","−","+","=": return textColorOperator
        case "C","±","%":        return .white
        default:                 return textColorNumber
        }
    }
}
