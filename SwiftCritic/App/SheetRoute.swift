//
//  SheetRoute.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/3/26.
//

enum SheetRoute: Identifiable {
    case configuration(SessionConfiguration?)
    
    var id: String {
        switch self {
        case .configuration: "configuration"
        }
    }
}
