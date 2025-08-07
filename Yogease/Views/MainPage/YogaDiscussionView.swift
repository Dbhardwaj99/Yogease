
//
//  YogaDiscussionView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct YogaDiscussionView: View {
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    var body: some View {
        VStack {
            Text("Yoga Discussion")
                .font(.title)
                .fontWeight(.bold)
                .matchedGeometryEffect(id: "yogaTitle", in: namespace)
            Text("Explore different types of yoga and their benefits.")
                .matchedGeometryEffect(id: "yogaDescription", in: namespace)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 200)
        .background(Color.blue)
        .cornerRadius(20)
        .matchedGeometryEffect(id: "yogaCard", in: namespace)
        .padding()
        .onTapGesture {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8, blendDuration: 0)) {
                isExpanded.toggle()
            }
        }
    }
}
