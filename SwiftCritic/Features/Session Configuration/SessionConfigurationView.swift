//
//  SessionConfigurationView.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/2/26.
//

import SwiftUI
import Foundation

struct SessionConfigurationView: View {
    @State private var configuration: SessionConfiguration
    
    init(configuration: SessionConfiguration? = nil) {
        if let configuration {
            _configuration = State(initialValue: configuration)
            return
        }
        
        _configuration = State(initialValue: SessionConfiguration(difficulty: .easy, category: .none, date: .now))
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Spacer()
            ScreenContainer(alignment: .leading) {
                // MARK: - New Review Header
                HeaderView()
                
                // MARK: - Categories
                CategoryView(selectedCategory: $configuration.category)
                
                // MARK: - Difficulties
                DifficultyView(selectedDifficulty: $configuration.difficulty)
            }
            
            GeneralButton {
                Text(Constants.Button.startReview)
                if configuration.category != .none, let subCategory = configuration.category.subCategory {
                    Image(systemName: Constants.Symbol.arrowRight)
                    Text(subCategory.displayName)
                }
            } action: {
                // TODO: - Add the action here to start the session
            }
            .disabled(configuration.category == .none)

        }
        .padding()
        .animation(.easeInOut(duration: 0.25), value: configuration.difficulty)
    }
}

private extension SessionConfigurationView {
    struct HeaderView: View {
        @Environment(\.dismiss) private var dismiss
        
        var body: some View {
            HStack {
                Text("New Review")
                    .font(.title)
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.gray)
                        .font(.title)
                }
                .accessibilityLabel("Close button")
            }
            .padding(.bottom)
        }
    }
    
    struct CategoryView: View {
        @Binding var selectedCategory: Category
        @State private var expandedCategory: Category?
        
        private let categories = Category.allCases
        
        var body: some View {
            VStack(alignment: .leading) {
                HStack {
                    Text("Category")
                        .font(.caption)
                    Spacer()
                    Text("Tap to pick a topic")
                        .font(.caption2)
                }
                .padding(.bottom, 2)
                
                ForEach(categories, id: \.self) { category in
                    CategoryRowView(selectedCategory: $expandedCategory, category: category)

                    // MARK: - Subcategories
                    if expandedCategory?.isSame(as: category) == true {
                        FlowLayout(spacing: 8) {
                            ForEach(category.subCategories, id: \.displayName) { subCategory in
                                SubCategoryView(selectedCategory: $selectedCategory, category: category, subCategory: subCategory)
                            }
                        }
                    }
                }
            }
            .padding(.bottom)
        }
    }
    
    struct CategoryRowView: View {
        @Binding var selectedCategory: Category?
        
        let category: Category
        
        var body: some View {
            HStack(spacing: 15) {
                Text(category.abbreviation)
                    .font(.caption)
                    .frame(width: 32, height: 32)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(category.color)
                            .opacity(0.2)
                    )
                Text(category.name)
                    .font(.headline)
                Spacer()
                Text("\(category.subCategories.count)")
                    .font(.caption)
                    .padding(5)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.gray)
                            .opacity(0.1)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.gray.opacity(0.2), lineWidth: 1)
                            
                    )
                Image(systemName: "chevron.right")
                    .frame(width: 15, height: 15)
                    .rotationEffect(.degrees(selectedCategory?.isSame(as: category) == true ? 90 : 0))
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(.gray)
                    .opacity(0.2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.tint.opacity(selectedCategory?.isSame(as: category) == true ? 1 : 0), lineWidth: 1)
            )
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.25)) {
                    selectedCategory = selectedCategory?.isSame(as: category) == true ? nil : category
                }
            }
        }
    }
    
    struct SubCategoryView: View {
        @Binding var selectedCategory: Category
        
        let category: Category
        let subCategory: any SubCategoryDisplayable
        
        var body: some View {
            HStack {
                if selectedCategory.subCategory?.isEqualTo(subCategory) == true {
                    Image(systemName: "checkmark")
                }
                Text(subCategory.displayName)
            }
            .padding(10)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(selectedCategory.subCategory?.isEqualTo(subCategory) == true ? .orange : .gray)
                    .opacity(selectedCategory.subCategory?.isEqualTo(subCategory) == true ? 0.8 : 0.2)
            )
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.25)) {
                    selectedCategory = category.updating(subCategory: subCategory)
                }
            }
        }
    }
    
    struct DifficultyView: View {
        @Binding var selectedDifficulty: Difficulty
        
        private let difficulties = Difficulty.allCases
        
        var body: some View {
            VStack(alignment: .leading) {
                // MARK: - Difficulty Section
                HStack {
                    Text("Difficulty")
                        .font(.caption)
                }
                .padding(.bottom, 2)
                
                // MARK: - Difficulty Items
                Picker("Options", selection: $selectedDifficulty.kind) {
                    ForEach(difficulties, id: \.self) { difficulty in
                        Text(difficulty.name)
                            .tag(difficulty.kind)
                    }
                }
                .pickerStyle(.segmented)
                .padding(5)
                
                if let config = $selectedDifficulty.customConfiguration {
                    CustomDifficultyView(config: config)
                }
                
                // MARK: - Difficulty Selection Info
                HStack(alignment: .firstTextBaseline) {
                    Text("//")
                        .foregroundStyle(.tint)
                    Text(selectedDifficulty.info)
                }
                .padding(.top, 8)
                .id(selectedDifficulty)
                .contentTransition(.interpolate)
            }
        }
    }
    
    struct CustomDifficultyView: View {
        @Binding var config: CustomDifficultyConfiguration
        
        private let codeLength = SnippetLength.allCases
        
        var body: some View {
            VStack(alignment: .leading) {
                // MARK: - Subtlety View
                SliderView(
                    title: "Subtlety",
                    currentSelection: config.subtlety.name,
                    currentValue: $config.subtlety.enumToDouble(),
                    numberOfOptions: Subtlety.allCases.count,
                    leftSliderTitle: Subtlety.obvious.name,
                    rightSliderTitle: Subtlety.hidden.name
                )
                .padding(.bottom)
                
                // MARK: - Snippet Length View
                HStack {
                    Text("Snippet Length")
                        .font(.headline)
                    Spacer()
                    Text(config.snippetLength.rawValue.capitalized)
                        .foregroundStyle(.tint)
                        .font(.subheadline)
                }
                
                Picker("Options", selection: $config.snippetLength) {
                    ForEach(codeLength, id: \.self) { length in
                        Text(length.rawValue.capitalized)
                    }
                }
                .pickerStyle(.segmented)
                .padding(5)
                
                if case .long = config.snippetLength {
                    HStack(alignment: .firstTextBaseline) {
                        Image(systemName: "info.circle")
                        Text("Long snippets take a few extra seconds to generate on-device")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.gray)
                            .opacity(0.2)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.gray.opacity(0.8), lineWidth: 1)
                    )
                }
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Red Herrings")
                        Text("Plant plausible non-issues")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    
                    Toggle("", isOn: $config.hasRedHerrings)
                        .padding()
                        .tint(.accentColor)
                }
                .padding(.top)
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.tint, lineWidth: 1)
            )
        }
    }

    struct SliderView: View {
        let title: String
        let currentSelection: String
        
        @Binding var currentValue: Double
        
        let numberOfOptions: Int
        
        let leftSliderTitle: String
        let rightSliderTitle: String
        
        var body: some View {
            VStack(alignment: .leading) {
                HStack {
                    Text(title)
                        .font(.headline)
                    Spacer()
                    Text(currentSelection)
                        .foregroundStyle(.tint)
                        .font(.subheadline)
                }
                Slider(value: $currentValue, in: 1...Double(numberOfOptions), step: 1)
                HStack {
                    Text(leftSliderTitle)
                    Spacer()
                    Text(rightSliderTitle)
                }
                .font(.caption)
            }
        }
    }
}

#Preview {
    SessionConfigurationView()
}
