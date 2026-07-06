//
//  ModelContext+Extensions.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/3/26.
//

import SwiftData
import Foundation

extension ModelContext {
    func fetch<T: PersistentModel>(_ model: T.Type,
                                   where predicate: Predicate<T>? = nil,
                                   limit: Int? = nil) -> [T]? {
        var descriptor = FetchDescriptor<T>(predicate: predicate)
        descriptor.fetchLimit = limit
        return try? self.fetch(descriptor)
    }
    
    func exists<T: PersistentModel>(_ model: T.Type,
                                    where predicate: Predicate<T>? = nil) -> Bool {
        let descriptor = FetchDescriptor<T>(predicate: predicate)
        let count = (try? self.fetchCount(descriptor)) ?? 0
        return count > 0
    }
}
