//
//  HapticFeedback.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//

import UIKit

struct HapticFeedback {

    static func light() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }
    
    static func medium() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }
}
