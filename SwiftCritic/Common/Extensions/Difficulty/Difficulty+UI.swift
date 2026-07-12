//
//  Difficulty+UI.swift
//  SwiftCritic
//

import SwiftUI

enum DifficultyKind: Hashable {
    case easy, medium, hard, custom
}

nonisolated extension Difficulty {
    var kind: DifficultyKind {
        switch self {
        case .easy: .easy
        case .medium: .medium
        case .hard: .hard
        case .custom: .custom
        }
    }
    
    var name: String {
        switch self {
        case .easy: "Easy"
        case .medium: "Medium"
        case .hard: "Hard"
        case .custom: "Custom"
        }
    }
    
    var shortName: String {
        switch self {
        case .easy: "Easy"
        case .medium: "Med"
        case .hard: "Hard"
        case .custom: "Cust"
        }
    }
    
    var info: String {
        switch self {
        case .easy:
            return "1–2 surface-level defects woven across ~15 lines."
        case .medium:
            return "2–3 subtle defects woven across ~25 lines."
        case .hard:
            return "3–4 hidden defects woven across ~35 lines. Reasoning required to catch them."
        case .custom(let config):
            let defectCount: String
            let subtletyWord: String
            switch config.subtlety {
            case .obvious:
                defectCount = "1–2"
                subtletyWord = "obvious"
            case .subtle:
                defectCount = "2–3"
                subtletyWord = "subtle"
            case .wellHidden:
                defectCount = "3–4"
                subtletyWord = "well-hidden"
            case .hidden:
                defectCount = "4–5"
                subtletyWord = "hidden"
            }

            let lineCount: String
            switch config.snippetLength {
            case .short: lineCount = "~15"
            case .medium: lineCount = "~25"
            case .long: lineCount = "~35"
            }

            let redHerringsText = config.hasRedHerrings ? " Some red herrings included." : ""

            return "\(defectCount) \(subtletyWord) defects woven across \(lineCount) lines.\(redHerringsText)"
        }
    }
    
    var color: Color {
        switch self {
        case .easy: .green
        case .medium: .orange
        case .hard: .red
        case .custom: .gray
        }
    }
}
