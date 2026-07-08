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
    
    @Test("This will test for generation of code from a given model and return a challenge with code and issues", arguments: [
        AIServiceGenerationCodeInput(difficulty: .easy, category: .apiDesign(.functionSignatures), date: .now)
    ])
    func shouldGenerateCode(input: AIServiceGenerationCodeInput) async throws {
        let model = SessionConfiguration(difficulty: input.difficulty, category: input.category, date: input.date)
        
        let challenge = try await aiService.generateCode(from: model)
        
        #expect(challenge.code == MC.GenerateCode.code)
        #expect(!challenge.issues.isEmpty)
    }
    
    @Test("This will test for evaluating code comments created by users and return", arguments: [
        AIServiceEvaluateCommentsInput(challenge: CodeChallenge(code: MC.GenerateCode.code, issues: []), feedback: .init(inlineComments: []))
    ])
    func shouldEvaluateComments(input: AIServiceEvaluateCommentsInput) async throws {
        let reviewEvaluation = try await aiService.evaluateComments(challenge: input.challenge, feedback: input.feedback)
        
        #expect(!reviewEvaluation.caught.isEmpty)
        #expect(!reviewEvaluation.missed.isEmpty)
        #expect(!reviewEvaluation.falsePositives.isEmpty)
        #expect(reviewEvaluation.score == MC.EvaluateComments.score)
        #expect(reviewEvaluation.feedback == MC.EvaluateComments.feedback)
    }
}
