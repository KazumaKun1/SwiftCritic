//
//  AppCoordinator.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/28/26.
//

import SwiftUI

enum AppRoute: Hashable {
    case home
    case review
    case result
    case history
}

@Observable
class AppCoordinator {
    var path = NavigationPath()
    var presentedSheet: SheetRoute?
    
    @ViewBuilder
    func build(route: AppRoute) -> some View {
        switch route {
        case .home:
            HomeView(viewModel: HomeViewModel(coordinator: self))
        case .review:
            Text("Review")
        case .result:
            Text("Result")
        case .history:
            Text("History")
        }
    }
    
    @ViewBuilder
    func build(sheet: SheetRoute) -> some View {
        switch sheet {
        case .configuration(let config):
            SessionConfigurationView(configuration: config)
        }
    }
}

// MARK: - Navigation Methods
extension AppCoordinator {
    func navigate(to route: AppRoute) { path.append(route) }
    func goBack() { if !path.isEmpty { path.removeLast() } }
    func goHome() { path.removeLast(path.count) }
}

// MARK: - Sheet Management
extension AppCoordinator {
    func presentSheet(_ route: SheetRoute) { presentedSheet = route }
    func dismissSheet() { presentedSheet = nil }
}
