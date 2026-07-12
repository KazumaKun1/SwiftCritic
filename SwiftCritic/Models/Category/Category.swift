//
//  Category.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/29/26.
//

// TODO: - Fix the OCP issue here in the future. Right now, doing a struct isn't fixing the whole problem.

nonisolated enum Category: Codable, CaseIterable, Hashable {
    case none
    case designPatterns(DesignPatternSubcategory)
    case programmingPrinciples(ProgrammingPrincipleSubcategory)
    case logicControlFlow(LogicControlFlowSubcategory)
    case memoryManagement(MemoryManagementSubcategory)
    case concurrency(ConcurrencySubcategory)
    case apiDesign(APIDesignSubcategory)
    
    static var allCases: [Category] {
        [.designPatterns(.adapter),
         .programmingPrinciples(.solid),
         .logicControlFlow(.conditionError),
         .memoryManagement(.arcPitfalls),
         .concurrency(.actorIsolation),
         .apiDesign(.protocolMisuse)]
    }
    
    var subCategories: [any SubCategoryDisplayable] {
        switch self {
        case .none: []
        case .designPatterns: DesignPatternSubcategory.allCases
        case .programmingPrinciples: ProgrammingPrincipleSubcategory.allCases
        case .logicControlFlow: LogicControlFlowSubcategory.allCases
        case .memoryManagement: MemoryManagementSubcategory.allCases
        case .concurrency: ConcurrencySubcategory.allCases
        case .apiDesign: APIDesignSubcategory.allCases
        }
    }
    
    var subCategory: (any SubCategoryDisplayable)? {
        switch self {
        case .none: nil
        case .designPatterns(let sub): sub
        case .programmingPrinciples(let sub): sub
        case .logicControlFlow(let sub): sub
        case .memoryManagement(let sub): sub
        case .concurrency(let sub): sub
        case .apiDesign(let sub): sub
        }
    }
    
    func updating(subCategory: any SubCategoryDisplayable) -> Category {
        switch self {
        case .none: return self
        case .designPatterns: if let sub = subCategory as? DesignPatternSubcategory { return .designPatterns(sub) }
        case .programmingPrinciples: if let sub = subCategory as? ProgrammingPrincipleSubcategory { return .programmingPrinciples(sub) }
        case .logicControlFlow: if let sub = subCategory as? LogicControlFlowSubcategory { return .logicControlFlow(sub) }
        case .memoryManagement: if let sub = subCategory as? MemoryManagementSubcategory { return .memoryManagement(sub) }
        case .concurrency: if let sub = subCategory as? ConcurrencySubcategory { return .concurrency(sub) }
        case .apiDesign: if let sub = subCategory as? APIDesignSubcategory { return .apiDesign(sub) }
        }
        
        return self
    }
    
    func isSame(as other: Category) -> Bool {
        switch (self, other) {
        case (.none, .none): true
        case (.designPatterns, .designPatterns): true
        case (.programmingPrinciples, .programmingPrinciples): true
        case (.logicControlFlow, .logicControlFlow): true
        case (.memoryManagement, .memoryManagement): true
        case (.concurrency, .concurrency): true
        case (.apiDesign, .apiDesign): true
        default: false
        }
    }
}
