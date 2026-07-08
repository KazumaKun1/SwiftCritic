//
//  Constants.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/7/26.
//

typealias MC = MockConstants

enum MockConstants {
    enum GenerateCode {
        static let code = "Test Code"
        
        enum CodeIssue {
            static let description = "Test Description"
            static let lintHint = "Lint hint number 1"
            static let severity = "Test severity number 1"
            static let visibilityLevel = "1"
        }
    }
    
    enum EvaluateComments {
        static let description = "Test Description"
        static let userComment = "Test Comment"
        static let explaination = "Test Explaination"
        static let score = 50
        static let feedback = "Test Feedback"
        
        enum Caught {
            static let severityNote = "Test Node"
        }
    }
}
