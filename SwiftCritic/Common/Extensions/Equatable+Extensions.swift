//
//  Equatable+Extensions.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/10/26.
//

extension Equatable {
    func isEqual(_ other: any Equatable) -> Bool {
        guard let otherConcrete = other as? Self else { return false }
        return self == otherConcrete
    }
}
