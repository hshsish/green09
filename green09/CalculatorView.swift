//
//  CalculatorView.swift
//  green09
//
//  Created by Karina Kazbekova on 03.04.2026.
//
import SwiftUI

struct CalculatorView: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var viewModel = CalculatorViewModel()
    
    private let buttonLayout = [
        ["C", "±", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]
    
    var body: some View {
        ZStack {
            adaptiveBackground
            
            VStack(spacing: 24) {
                displayView
                buttonsGrid
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
    }
    
    private var adaptiveBackground: some View {
        Group {
            if colorScheme == .dark {
                LinearGradient(
                    colors: [Color(hex: "9c6d82"), Color.black],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            } else {
                LinearGradient(
                    colors: [Color(hex: "FFD1DC"), Color.white],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }
        .ignoresSafeArea()
    }
    
    private var displayView: some View {
        Text(viewModel.displayText)
            .font(.system(size: 48, weight: .medium, design: .rounded))
            .foregroundColor(Color(hex: "D88598"))
            .lineLimit(1)
            .minimumScaleFactor(0.4)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(20)
            .background(.white.opacity(0.85))
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(
                color: colorScheme == .dark
                    ? Color(hex: "D88598").opacity(0.3)
                    : Color(hex: "FFD1DC").opacity(0.2),
                radius: 10,
                y: 5
            )
    }
    
    private var buttonsGrid: some View {
        VStack(spacing: 12) {
            ForEach(buttonLayout, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { title in
                        CalculatorButton(title: title) {
                            viewModel.press(title)
                        }
                        .frame(height: 72)
                        .frame(maxWidth: title == "0" ? .infinity : nil)
                    }
                }
            }
        }
    }
}
