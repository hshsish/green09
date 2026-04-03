//
//  CalculatorEngine.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//


import SwiftUI

final class CalculatorEngine {

    private var accumulator: Double?
    private var pendingOperation: String?
    private var isWaitingForSecondOperand: Bool = false
    private(set) var display: String = "0"
    
    func inputDigit(_ digit: String) {
        if isWaitingForSecondOperand {
            display = digit
            isWaitingForSecondOperand = false
        } else {
            display = display == "0" ? digit : display + digit
        }
    }
    
    func inputDecimal() {
        if isWaitingForSecondOperand {
            display = "0."
            isWaitingForSecondOperand = false
            return
        }
        if !display.contains(".") {
            display += "."
        }
    }
    
    func performOperation(_ op: String) throws {
        let currentValue = try parseCurrentDisplay()
        
        if let acc = accumulator, let pending = pendingOperation, !isWaitingForSecondOperand {
            let result = try calculate(acc, currentValue, pending)
            display = formatNumber(result)
            accumulator = result
        } else {
            accumulator = currentValue
        }
        
        pendingOperation = op
        isWaitingForSecondOperand = true
    }
    
    func evaluate() throws {
        guard let acc = accumulator, let pending = pendingOperation else { return }
        let currentValue = try parseCurrentDisplay()
        let result = try calculate(acc, currentValue, pending)
        display = formatNumber(result)
        
        accumulator = nil
        pendingOperation = nil
        isWaitingForSecondOperand = false
    }
    
    func reset() {
        display = "0"
        accumulator = nil
        pendingOperation = nil
        isWaitingForSecondOperand = false
    }
    
    func toggleSign() throws {
        let value = try parseCurrentDisplay()
        display = formatNumber(-value)
    }
    
    func percent() throws {
        let value = try parseCurrentDisplay()
        display = formatNumber(value / 100.0)
    }
    
    private func parseCurrentDisplay() throws -> Double {
        guard let num = Double(display) else {
            throw CalculatorError.overflow
        }
        return num
    }
    
    private func calculate(_ first: Double, _ second: Double, _ op: String) throws -> Double {
        switch op {
        case "+": return first + second
        case "−": return first - second
        case "×": return first * second
        case "÷":
            guard second != 0 else { throw CalculatorError.divisionByZero }
            return first / second
        default: return second
        }
    }
    
    private func formatNumber(_ number: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 8
        formatter.minimumFractionDigits = 0
        formatter.usesGroupingSeparator = false
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: NSNumber(value: number)) ?? "0"
    }
}
