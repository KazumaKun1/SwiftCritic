//
//  Category.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/29/26.
//

nonisolated enum Category: Codable, CaseIterable, Hashable {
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
        case .designPatterns: DesignPatternSubcategory.allCases
        case .programmingPrinciples: ProgrammingPrincipleSubcategory.allCases
        case .logicControlFlow: LogicControlFlowSubcategory.allCases
        case .memoryManagement: MemoryManagementSubcategory.allCases
        case .concurrency: ConcurrencySubcategory.allCases
        case .apiDesign: APIDesignSubcategory.allCases
        }
    }
    
    var subCategory: any SubCategoryDisplayable {
        switch self {
        case .designPatterns(let sub): sub
        case .programmingPrinciples(let sub): sub
        case .logicControlFlow(let sub): sub
        case .memoryManagement(let sub): sub
        case .concurrency(let sub): sub
        case .apiDesign(let sub): sub
        }
    }
}
