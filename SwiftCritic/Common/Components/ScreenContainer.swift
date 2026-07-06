//
//  ScreenContainer.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/30/26.
//

import SwiftUI

struct ScreenContainer<Content: View>: View {
    let alignment: HorizontalAlignment
    
    @ViewBuilder var content: Content
    
    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: alignment) {
                    content
                }
                .frame(minHeight: proxy.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .padding(.bottom)
        .ignoresSafeArea(edges: .bottom)
    }
}
