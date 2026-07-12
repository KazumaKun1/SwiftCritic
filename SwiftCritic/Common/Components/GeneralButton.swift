//
//  GeneralButton.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 6/28/26.
//

import SwiftUI

struct GeneralButton<Content: View>: View {
    @ViewBuilder let content: Content
    
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                content
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
        }
        .buttonBorderShape(.roundedRectangle)
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    GeneralButton(content: { Text("Start your first review") }, action: {})
}
