//
//  AIServiceTests.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/6/26.
//

import Testing
import Foundation
@testable import SwiftCritic

struct AIServiceTests {
    var aiService: AIServiceProtocol!
    
    init() {
        aiService = MockAIService()
    }
    
    @Test("This will test", arguments: [
        AIServiceInput(difficulty: .easy, category: .apiDesign(.functionSignatures), date: .now)
    ])
    func shouldGenerateCode(input: AIServiceInput) async throws {
        let model = SessionConfiguration(difficulty: input.difficulty, category: input.category, date: input.date)
        
        let challenge = try await aiService.generateCode(from: model)
        
        #expect(challenge.code == "Test code")
    }
}
