//
//  HomeView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/22/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    let viewModel: HomeViewModel
    
    @Query private var sessions: [SessionRecord]
    
    init(viewModel: HomeViewModel) {
        var descriptor = FetchDescriptor<SessionRecord>()
        descriptor.fetchLimit = 1
        
        _sessions = Query(descriptor)
        
        self.viewModel = viewModel
    }

    var body: some View {
        if sessions.isEmpty {
            FirstTimeUserView(viewModel: viewModel)
        } else {
            ExistingUserView(viewModel: viewModel)
        }
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel(coordinator: AppCoordinator()))
}
