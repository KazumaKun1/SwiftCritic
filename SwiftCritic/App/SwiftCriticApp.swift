//
//  SwiftCriticApp.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/22/26.
//

import SwiftUI
import SwiftData

@main
struct SwiftCriticApp: App {
    @State private var coordinator = AppCoordinator()
    
    init() {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 15, weight: .medium)
        ]
        
        UISegmentedControl.appearance().setTitleTextAttributes(attributes, for: .normal)
        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor.systemOrange
    }
    
    let sharedModelContainer: ModelContainer = {
        let schema = Schema([
            SessionRecord.self,
            SessionConfiguration.self
        ])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            AppCoordinatorView(coordinator: coordinator)
        }
        .modelContainer(sharedModelContainer)
    }
}
