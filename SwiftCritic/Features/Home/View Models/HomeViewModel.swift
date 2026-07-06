//
//  HomeViewModel.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/3/26.
//

import SwiftUI

@Observable
class HomeViewModel {
    private let coordinator: AppCoordinator
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }
        
    func startReviewTapped(with configuration: SessionConfiguration?) {
        coordinator.presentSheet(.configuration(configuration))
    }
}
