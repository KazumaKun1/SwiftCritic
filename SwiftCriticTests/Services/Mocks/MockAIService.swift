//
//  MockAIService.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/6/26.
//

@testable import SwiftCritic

final class MockAIService: AIServiceProtocol {
    func generateCode(from configuration: SessionConfiguration) async throws -> CodeChallenge {
        CodeChallenge(code: "Test code", issues: [])
    }
    
    func evaluateComments(challenge: CodeChallenge, feedback: CodeFeedback) async throws -> ReviewEvaluation {
        ReviewEvaluation(caught: [], missed: [], falsePositives: [], score: 50, feedback: "")
    }
}
