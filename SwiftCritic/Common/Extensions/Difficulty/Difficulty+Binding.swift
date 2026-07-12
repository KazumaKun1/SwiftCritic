//
//  Difficulty+Binding.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/11/26.
//

import SwiftUI

extension Binding where Value == Difficulty {
    var customConfiguration: Binding<CustomDifficultyConfiguration>? {
        guard case .custom(let config) = wrappedValue else { return nil }
        return Binding<CustomDifficultyConfiguration>(
            get: {
                guard case .custom(let config) = wrappedValue else { return config }
                return config
            },
            set: { wrappedValue = .custom($0) }
        )
    }
    
    var kind: Binding<DifficultyKind> {
        Binding<DifficultyKind>(
            get: { wrappedValue.kind },
            set: { newKind in
                switch newKind {
                case .easy: wrappedValue = .easy
                case .medium: wrappedValue = .medium
                case .hard: wrappedValue = .hard
                case .custom:
                    if case .custom = wrappedValue { return }
                    wrappedValue = .custom(.init(subtlety: .obvious, snippetLength: .short, hasRedHerrings: true))
                }
            }
        )
    }
}
