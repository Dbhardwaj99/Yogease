
//
//  MainPageView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct MainPageView: View {
    @Binding var isMeditateExpanded: Bool
    @Binding var isStreakExpanded: Bool
    @Binding var isYogaExpanded: Bool
    var namespace: Namespace.ID

    var body: some View {
        ZStack {
            NavigationView {
                ScrollView {
                    VStack {
                        MeditateView(isExpanded: $isMeditateExpanded, namespace: namespace)
                        StreakView(isExpanded: $isStreakExpanded, namespace: namespace)
                        YogaDiscussionView(isExpanded: $isYogaExpanded, namespace: namespace)
                    }
                }
                .navigationTitle("YogEase")
            }
        }
    }
}
