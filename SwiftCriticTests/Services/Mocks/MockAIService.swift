//
//  MockAIService.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/6/26.
//

@testable import SwiftCritic

final class MockAIService: AIServiceProtocol {
    func generateCode(from configuration: SessionConfiguration) async throws -> CodeChallenge {
        CodeChallenge(code: MC.GenerateCode.code,
                      issues: [
                                .init(
                                        description: MC.GenerateCode.CodeIssue.description,
                                        lineHint: MC.GenerateCode.CodeIssue.lintHint,
                                        severity: MC.GenerateCode.CodeIssue.severity,
                                        visibilityLevel: MC.GenerateCode.CodeIssue.visibilityLevel
                                    )
                      ])
    }
    
    func evaluateComments(challenge: CodeChallenge, feedback: CodeFeedback) async throws -> ReviewEvaluation {
        ReviewEvaluation(caught: [
            .init(
                defectDescription: MC.EvaluateComments.description,
                userComment: MC.EvaluateComments.userComment,
                severityNote: MC.EvaluateComments.Caught.severityNote
            )
        ], missed: [
            .init(
                defectDescription: MC.EvaluateComments.description,
                explanation: MC.EvaluateComments.explaination
            )
        ], falsePositives: [
            .init(
                userComment: MC.EvaluateComments.userComment,
                explanation: MC.EvaluateComments.explaination)
        ], score: MC.EvaluateComments.score, feedback: MC.EvaluateComments.feedback)
    }
}
