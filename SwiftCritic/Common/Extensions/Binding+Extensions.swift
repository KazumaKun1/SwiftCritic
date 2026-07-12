//
//  Binding+Extensions.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/11/26.
//

import SwiftUI

extension Binding where Value: RawRepresentable, Value.RawValue == Int {
    func enumToDouble() -> Binding<Double> {
        Binding<Double>(
            get: { Double(wrappedValue.rawValue) },
            set: { newValue in
                if let mappedEnum = Value(rawValue: Int(newValue)) {
                    wrappedValue = mappedEnum
                }
            }
        )
    }
}
