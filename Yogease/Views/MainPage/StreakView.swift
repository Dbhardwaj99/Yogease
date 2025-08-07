
//
//  StreakView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct StreakView: View {
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    var body: some View {
        VStack {
            Text("Streak")
                .font(.title)
                .fontWeight(.bold)
                .matchedGeometryEffect(id: "streakTitle", in: namespace)
            Text("Track your progress and stay motivated.")
                .matchedGeometryEffect(id: "streakDescription", in: namespace)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 200)
        .background(Color.green)
        .cornerRadius(20)
        .matchedGeometryEffect(id: "streakCard", in: namespace)
        .padding()
        .onTapGesture {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8, blendDuration: 0)) {
                isExpanded.toggle()
            }
        }
    }
}
