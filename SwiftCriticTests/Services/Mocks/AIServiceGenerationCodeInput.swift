//
//  AIServiceInput.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/6/26.
//
import Foundation
@testable import SwiftCritic

struct AIServiceGenerationCodeInput {
    let difficulty: Difficulty
    let category: SwiftCritic::Category
    let date: Date
}
