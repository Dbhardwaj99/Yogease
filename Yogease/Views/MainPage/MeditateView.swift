
//
//  MeditateView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct MeditateView: View {
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    var body: some View {
        VStack {
            Text("Meditate")
                .font(.title)
                .fontWeight(.bold)
                .matchedGeometryEffect(id: "meditateTitle", in: namespace)
            Text("Guided meditations for you")
                .matchedGeometryEffect(id: "meditateDescription", in: namespace)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 200)
        .background(Color.red)
        .cornerRadius(20)
        .matchedGeometryEffect(id: "meditateCard", in: namespace)
        .padding()
        .onTapGesture {
            withAnimation(.spring()) {
                isExpanded.toggle()
            }
        }
    }
}
