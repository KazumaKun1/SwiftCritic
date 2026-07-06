//
//  AppCoordinatorView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/3/26.
//

import SwiftUI

struct AppCoordinatorView: View {
    @Bindable var coordinator: AppCoordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            coordinator.build(route: .home)
                .navigationDestination(for: AppRoute.self) { route in
                    coordinator.build(route: route)
                }
        }
        .sheet(item: $coordinator.presentedSheet) { sheet in
            coordinator.build(sheet: sheet)
                .presentationDragIndicator(.visible)
        }
        .tint(.orange)
    }
}
