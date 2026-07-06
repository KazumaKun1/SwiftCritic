//
//  HomeView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/22/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    let viewModel: HomeViewModel

    var body: some View {
        if !modelContext.exists(SessionRecord.self) {
            FirstTimeUserView(viewModel: viewModel)
        } else {
            ExistingUserView(viewModel: viewModel)
        }
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel(coordinator: AppCoordinator()))
}
