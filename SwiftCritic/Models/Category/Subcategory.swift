//
//  Subcategory.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/29/26.
//

protocol SubCategoryDisplayable: CaseIterable, Hashable {
    var displayName: String { get }
}

extension SubCategoryDisplayable {
    func isEqualTo(_ other: any SubCategoryDisplayable) -> Bool {
        isEqual(other)
    }
}

nonisolated enum DesignPatternSubcategory: String, Codable, SubCategoryDisplayable {
    case builder
    case factory
    case singleton
    case adapter
    case facade
    case observer
    case strategy
    case decorator
    case composite
    case coordinator
    
    var displayName: String { name }
}

nonisolated enum ProgrammingPrincipleSubcategory: String, Codable, SubCategoryDisplayable {
    case solid
    case dry
    case yagni
    case kiss
    case separationOfConcerns
    
    var displayName: String { name }
}

nonisolated enum LogicControlFlowSubcategory: String, Codable, SubCategoryDisplayable {
    case offByOne
    case optionalMisuse
    case missingGuardClause
    case forceUnwrap
    case conditionError
    
    var displayName: String { name }
}

nonisolated enum MemoryManagementSubcategory: String, Codable, SubCategoryDisplayable {
    case retainCycles
    case weakUnownedMisuse
    case closureCaptures
    case arcPitfalls
    case deinitNotCalled
    
    var displayName: String { name }
}

nonisolated enum ConcurrencySubcategory: String, Codable, SubCategoryDisplayable {
    case actorIsolation
    case raceConditions
    case taskMisuse
    case asyncAwaitErrors
    case sendableViolations
    
    var displayName: String { name }
}

nonisolated enum APIDesignSubcategory: String, Codable, SubCategoryDisplayable {
    case namingClarity
    case accessControl
    case leakingInternals
    case functionSignatures
    case protocolMisuse
    
    var displayName: String { name }
}
