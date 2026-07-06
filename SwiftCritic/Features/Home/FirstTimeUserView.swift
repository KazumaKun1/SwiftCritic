//
//  FirstTimeUserView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/28/26.
//

import SwiftUI

struct FirstTimeUserView: View {
    @State var viewModel: HomeViewModel
    
    var body: some View {
        VStack(alignment: .leading) {
            ScreenContainer(alignment: .leading) {
                // MARK: - Title
                NavigationTitleView()
                
                Spacer()
                
                // MARK: - Logo
                LogoView()
                
                // MARK: - Content
                ContentView()
                
                Spacer()
            }
            
            // MARK: - Action
            GeneralButton(text: "Start your first review", iconName: "arrow.right") {
                viewModel.startReviewTapped(with: nil)
            }
        }
        .padding()
    }
}

private extension FirstTimeUserView {
    struct LogoView: View {
        var body: some View {
            Image(systemName: "ellipsis.curlybraces")
                .font(.largeTitle)
                .foregroundStyle(.tint)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.gray)
                        .opacity(0.2)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.gray.opacity(0.5), lineWidth: 1)
                )
        }
    }
    
    struct ContentView: View {
        var body: some View {
            VStack(alignment: .leading) {
                Text("Find the bug before the compiler does.")
                    .font(.title)
                    .padding(.vertical, 10)
                Text("Read an AI-generated Swift snippet, flag the lines you think are wrong, and get scored on what you caught, missed and over-called.")
                    .font(.subheadline)
                    .padding(.bottom)
                NumberedStepRow(number: 1, text: "Pick a category & difficulty", color: .pink)
                NumberedStepRow(number: 2, text: "Flag suspect lines & comment", color: .blue)
                NumberedStepRow(number: 3, text: "Get scored feedback instantly", color: .green)
            }
        }
    }
}

#Preview {
    FirstTimeUserView(viewModel: HomeViewModel(coordinator: AppCoordinator()))
}
