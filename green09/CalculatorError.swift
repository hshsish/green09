//
//  CalculatorError.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//

import SwiftUI

enum CalculatorError: LocalizedError {
    case divisionByZero
    case overflow
    
    var errorDescription: String? {
        switch self {
        case .divisionByZero: "Деление на ноль"
        case .overflow: "Число слишком большое"
        }
    }
}

enum AppTheme {
    static let errorPink = Color(hex: "D88598")
    static let displayText = Color.pink.opacity(0.85)
}
