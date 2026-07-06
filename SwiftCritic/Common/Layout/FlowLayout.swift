//
//  FlowLayout.swift
//  SwiftCritic
//
//  Created by Arviejhay Alejandro on 7/4/26.
//

import SwiftUI

struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let containerWidth = proposal.width ?? .infinity
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        return calculateLayout(sizes: sizes, containerWidth: containerWidth).size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let containerWidth = proposal.width ?? .infinity
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let offsets = calculateLayout(sizes: sizes, containerWidth: containerWidth).offsets
        
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + offsets[index].x, y: bounds.minY + offsets[index].y), proposal: .unspecified)
        }
    }
}

private extension FlowLayout {
    func calculateLayout(sizes: [CGSize], containerWidth: CGFloat) -> (offsets: [CGPoint], size: CGSize) {
        var offsets: [CGPoint] = []
        var currentPosition = CGPoint.zero
        var lineHeight: CGFloat = 0
        var maxX: CGFloat = 0
        
        for size in sizes {
            if currentPosition.x + size.width > containerWidth {
                currentPosition.x = 0
                currentPosition.y += lineHeight + spacing
            }
            
            offsets.append(currentPosition)
            currentPosition.x += size.width + spacing
            maxX = max(maxX, currentPosition.x)
            lineHeight = max(lineHeight, size.height)
        }
        
        return (offsets, CGSize(width: maxX, height: currentPosition.y + lineHeight))
    }
}
