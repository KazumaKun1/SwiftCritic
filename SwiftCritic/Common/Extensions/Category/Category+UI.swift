//
//  Category+UI.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/30/26.
//

// TODO: - For future implementation, find a way to make this avoid OCP violation even enum are supposed to be exhaustive.

import SwiftUI
import Foundation

nonisolated extension Category {
    var name: String {
        switch self {
        case .none: "No Category Selected"
        case .designPatterns: "Design Patterns"
        case .programmingPrinciples: "Programming Principles"
        case .logicControlFlow: "Logic and Control Flow"
        case .memoryManagement: "Memory Management"
        case .concurrency: "Concurrency"
        case .apiDesign: "API Design"
        }
    }
    
    var abbreviation: String {
        switch self {
        case .none: "NA"
        case .designPatterns: "DP"
        case .programmingPrinciples: "PP"
        case .logicControlFlow: "LC"
        case .memoryManagement: "MM"
        case .concurrency: "Co"
        case .apiDesign: "AD"
        }
    }
    
    var color: Color {
        switch self {
        case .none: .gray
        case .designPatterns: .red
        case .programmingPrinciples: .pink
        case .logicControlFlow: .teal
        case .memoryManagement: .blue
        case .concurrency: .green
        case .apiDesign: .yellow
        }
    }
}
