//
//  ExistingUserView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/28/26.
//

import SwiftUI
import SwiftData

struct ExistingUserView: View {
    let viewModel: HomeViewModel

    @Query(sort: \SessionConfiguration.date) private var recentConfigurations: [SessionConfiguration]
    @Query(sort: \SessionRecord.date) private var recentSessions: [SessionRecord]

    init(viewModel: HomeViewModel) {
        var configurationDescriptor = FetchDescriptor<SessionConfiguration>()
        var sessionDescriptor = FetchDescriptor<SessionRecord>()

        configurationDescriptor.fetchLimit = 2
        sessionDescriptor.fetchLimit = 5

        _recentConfigurations = Query(configurationDescriptor)
        _recentSessions = Query(sessionDescriptor)
        
        self.viewModel = viewModel
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            ScreenContainer(alignment: .leading) {
                // MARK: - Navigation Title
                NavigationTitleView()
                    .padding(.bottom)
                
                // MARK: - Header
                HeaderView()
                
                // MARK: - Quick Start Section Row
                QuickStartSectionView(configurations: recentConfigurations)
                
                // MARK: - Quick Start Items
                HStack(spacing: 15) {
                    ForEach(recentConfigurations, id: \.self) { configuration in
                        QuickStartCardView(configuration: configuration)
                    }
                }
                
                // MARK: - Recent Sessions Section Title
                RecentSessionSectionView(sessions: recentSessions)
                
                VStack(spacing: 15) {
                    ForEach(recentSessions, id: \.self) { session in
                        RecentSessionRow(session: session)
                    }
                }
                
                Spacer()
            }
            
            // MARK: - Action
            GeneralButton {
                Text(Constants.Button.startReview)
                Image(systemName: Constants.Symbol.arrowRight)
                    .font(.caption)
            } action: {
                viewModel.startReviewTapped(with: nil)
            }
        }
        .padding(.horizontal)
        .padding(.top)
    }
}

private extension ExistingUserView {
    struct HeaderView: View {
        var body: some View {
            VStack(alignment: .leading) {
                Text("Ready to review?")
                    .font(.title)
                Text("Sharpen your eye on real Swift defects")
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom)
        }
    }
    
    struct QuickStartSectionView: View {
        let configurations: [SessionConfiguration]
        
        var body: some View {
            HStack {
                Text("Quick Start")
                    .font(.callout)
                Text("picks up your last setup")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
                if configurations.count >= 2 {
                    SeeAllButton {
                        
                    }
                }
            }
            .padding(.bottom, 8)
        }
    }
    
    struct SeeAllButton: View {
        let action: () -> Void
        
        var body: some View {
            Button("See all") {
                action()
            }
            .font(.callout)
            .tint(.accentColor)
        }
    }
    
    struct QuickStartCardView: View {
        let configuration: SessionConfiguration
        
        var body: some View {
            VStack(alignment: .leading) {
                VStack(alignment: .leading) {
                    DifficultyTag(difficulty: configuration.difficulty)
                        .padding(.bottom, 4)
                    VStack(alignment: .leading, spacing: 5) {
                        Text(configuration.category.name)
                            .font(.headline)
                        Text(configuration.category.subCategory?.displayName ?? "")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(.gray)
                    .opacity(0.2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.gray.opacity(0.3), lineWidth: 1)
            )
        }
    }
    
    struct RecentSessionSectionView: View {
        let sessions: [SessionRecord]
        
        var body: some View {
            HStack {
                Text("Recent sessions")
                    .font(.callout)
                Spacer()
                if sessions.count >= 5 {
                    SeeAllButton {
                        
                    }
                }
            }
            .padding(.vertical)
        }
    }
    
    struct RecentSessionRow: View {
        let session: SessionRecord
        
        var body: some View {
            HStack(spacing: 10) {
                DifficultyTag(difficulty: session.difficulty)
                    .frame(width: 50)
                VStack(alignment: .leading) {
                    Text(session.category.name)
                        .font(.headline)
                    Text("\(session.date.relativeDisplay) - \(session.category.subCategory?.displayName ?? "")")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text("\(session.score.value)")
                    .fontWeight(.bold)
                    .foregroundStyle(session.score.rating.color)
            }
            .padding(.vertical)
            .padding(.trailing)
            .padding(.leading, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(.gray)
                    .opacity(0.2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.gray.opacity(0.3), lineWidth: 1)
            )
        }
    }
}

#Preview {
    ExistingUserView(viewModel: HomeViewModel(coordinator: AppCoordinator()))
        .modelContainer(for: SessionConfiguration.self, inMemory: true)
}
