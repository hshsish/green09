//
//  CalculatorViewModel.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//

import SwiftUI

@MainActor
final class CalculatorViewModel: ObservableObject {
    @Published var displayText: String = "0"
    @Published var isError: Bool = false
    
    private let engine = CalculatorEngine()
    
    func press(_ title: String) {
        isError = false
        do {
            switch title {
            case "C": engine.reset()
            case "=": try engine.evaluate()
            case "±": try engine.toggleSign()
            case "%": try engine.percent()
            case "÷", "×", "−", "+": try engine.performOperation(title)
            case ".": engine.inputDecimal()
            default: engine.inputDigit(title)
            }
            displayText = engine.display
        } catch {
            isError = true
            displayText = "Error"
            engine.reset()
        }
    }
}
