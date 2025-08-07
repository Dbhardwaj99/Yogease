//
//  Constants.swift
//  Yogease
//
//  Created by MacBook Pro on 05/08/25.
//

import Foundation
import UIKit

enum AppConstants {
    // MARK: - Dimensions
    enum Dimensions {
        static let screenWidth: CGFloat = UIScreen.main.bounds.width
        static let screenHeight: CGFloat = UIScreen.main.bounds.height
        static let navBarHeight: CGFloat = 44.0
        static let tabBarHeight: CGFloat = 49.0
//        static let safeAreaTop: CGFloat = UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0
//        static let safeAreaBottom: CGFloat = UIApplication.shared.windows.first?.safeAreaInsets.bottom ?? 0
        
        static let defaultPadding: CGFloat = 16.0
        static let smallPadding: CGFloat = 8.0
        static let largePadding: CGFloat = 24.0
        
        static let cornerRadiusSmall: CGFloat = 8.0
        static let cornerRadiusMedium: CGFloat = 12.0
        static let cornerRadiusLarge: CGFloat = 16.0
    }
    
    // MARK: - Font Sizes
    enum FontSizes {
        static let title: CGFloat = 24.0
        static let subtitle: CGFloat = 18.0
        static let body: CGFloat = 16.0
        static let caption: CGFloat = 14.0
        static let small: CGFloat = 12.0
    }
    
    // MARK: - Animation
    enum Animation {
        static let defaultDuration: TimeInterval = 0.3
        static let fastDuration: TimeInterval = 0.2
        static let slowDuration: TimeInterval = 0.5
    }
    
    // MARK: - Colors
    enum Colors {
        static let primary = UIColor.systemBlue
        static let secondary = UIColor.systemGray
        static let background = UIColor.systemBackground
        static let accent = UIColor.systemOrange
    }
}
