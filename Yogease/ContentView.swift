//
//  ContentView.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isMeditateExpanded = false
    @State private var isStreakExpanded = false
    @State private var isYogaExpanded = false
    @Namespace var namespace
    
    var body: some View {
        ZStack{
            TabView {
                MainPageView(isMeditateExpanded: $isMeditateExpanded, isStreakExpanded: $isStreakExpanded, isYogaExpanded: $isYogaExpanded, namespace: namespace)
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                
                TransitionTestView()
                    .tabItem {
                        Label("Search", systemImage: "magnifyingglass")
                    }
                
                ExploreView()
                    .tabItem {
                        Label("Explore", systemImage: "safari.fill")
                    }
                
                ProfileView()
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }
            }
            
            if isMeditateExpanded {
                ExpandedMeditateView(isExpanded: $isMeditateExpanded, namespace: namespace)
            }
            
            if isStreakExpanded {
                ExpandedStreakView(isExpanded: $isStreakExpanded, namespace: namespace)
            }
            
            if isYogaExpanded {
                ExpandedYogaDiscussionView(isExpanded: $isYogaExpanded, namespace: namespace)
            }
        }
    }
}
