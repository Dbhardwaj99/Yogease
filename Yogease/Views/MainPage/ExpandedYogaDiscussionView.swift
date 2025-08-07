
//
//  ExpandedYogaDiscussionView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct ExpandedYogaDiscussionView: View {
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Top colored section
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 0)
                        .fill(Color.blue)
                        .matchedGeometryEffect(id: "yogaCard", in: namespace)
                        .frame(height: 200)

                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 0) {
                            Spacer()
                            Button(action: {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                    isExpanded = false
                                }
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 32))
                                    .foregroundColor(.white)
                                    .padding(16)
                            }
                        }
                        .padding(.trailing, 16)
                        .padding(.top, 50)

                        Text("Yoga Discussion")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)
                            .padding(.leading, 16)
                            .matchedGeometryEffect(id: "yogaTitle", in: namespace)

                        Text("Explore different types of yoga and their benefits.")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .padding(.leading, 16)
                            .matchedGeometryEffect(id: "yogaDescription", in: namespace)
                    }
                }

                // Bottom white content
                VStack(alignment: .leading, spacing: 8) {
                    Text("Detailed description goes here.")
                        .font(.body)
                        .foregroundColor(.black)

                    Text("You can add more components like buttons, images, or even scrollable content.")
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    Spacer()
                }
                .padding(.leading, 16)
                .padding(.top, 20)
                .background(Color.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .ignoresSafeArea()
        }
        .zIndex(1)
        .navigationBarHidden(true)
    }
}
