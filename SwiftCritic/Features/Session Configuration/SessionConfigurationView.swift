//
//  SessionConfigurationView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/2/26.
//

import SwiftUI

struct SessionConfigurationView: View {
    @State private var configuration: SessionConfiguration
    
    private let categories = Category.allCases
    private let difficulties = Difficulty.allCases
    
    init(configuration: SessionConfiguration? = nil) {
        if let configuration {
            _configuration = State(initialValue: configuration)
            return
        }
        
        // TODO: - Adjust this for the category to have a default non-selected value
        _configuration = State(initialValue: SessionConfiguration(difficulty: .easy, category: .concurrency(.actorIsolation), date: .now))
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            ScreenContainer(alignment: .leading) {
                // MARK: - New Review Header
                HStack {
                    Text("New Review")
                        .font(.title)
                    Spacer()
                    Button {
                        
                    } label: {
                        Image(systemName: "xmark.circle")
                            .tint(.accentColor)
                    }
                }
                .padding(.bottom)
                
                // MARK: - Category Section
                HStack {
                    Text("Category")
                        .font(.caption)
                }
                .padding(.bottom, 2)
                
                // MARK: - Categories
                VStack(alignment: .leading) {
                    ForEach(categories, id: \.self) { category in
                        Text(category.name)
                            .font(.title3)
                        
                        // MARK: - Subcategories
                        FlowLayout(spacing: 8) {
                            ForEach(category.subCategories, id: \.displayName) { subCategory in
                                Text(subCategory.displayName)
                                    .padding(10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(.gray)
                                            .opacity(0.2)
                                    )
                            }
                        }
                    }
                }
                .padding(.bottom)
                
                // MARK: - Difficulty Section
                HStack {
                    Text("Difficulty")
                        .font(.caption)
                }
                .padding(.bottom, 2)
            }
            
            // TODO: - Implement the rest of the UIs here
        }
    }
}

#Preview {
    SessionConfigurationView()
}
