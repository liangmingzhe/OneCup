//
//  Theme.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

// 应用主题颜色定义
struct AppTheme {
    // 主色调
    static let primaryColor = Color("AccentColor")
    
    // 背景色
    static let backgroundColorLight = Color(red: 0.97, green: 0.97, blue: 0.98)
    static let backgroundColorDark = Color(red: 0.1, green: 0.1, blue: 0.12)
    
    // 卡片背景色
    static let cardBackgroundColorLight = Color.white
    static let cardBackgroundColorDark = Color(red: 0.15, green: 0.15, blue: 0.18)
    
    // 文字颜色
    static let textColorLight = Color.black
    static let textColorDark = Color.white
    
    static let secondaryTextColorLight = Color(red: 0.4, green: 0.4, blue: 0.4)
    static let secondaryTextColorDark = Color(red: 0.7, green: 0.7, blue: 0.7)
    
    // 边框颜色
    static let borderColorLight = Color(red: 0.9, green: 0.9, blue: 0.9)
    static let borderColorDark = Color(red: 0.3, green: 0.3, blue: 0.3)
    
    // 饮品类型颜色
    static let milkTeaColor = Color(red: 0.85, green: 0.65, blue: 0.35) // 奶茶色
    static let coffeeColor = Color(red: 0.55, green: 0.35, blue: 0.15)  // 咖啡色
    static let juiceColor = Color(red: 0.95, green: 0.55, blue: 0.35)   // 果汁色
    static let teaColor = Color(red: 0.75, green: 0.85, blue: 0.35)     // 茶色
    static let yogurtColor = Color(red: 0.55, green: 0.85, blue: 0.65)  // 酸奶色
    static let otherColor = Color(red: 0.65, green: 0.65, blue: 0.85)   // 其他色
}

// 颜色扩展，用于根据配色方案返回适当的颜色
extension Color {
    static let themeBackground = Color(UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark
            ? UIColor(red: 0.1, green: 0.1, blue: 0.12, alpha: 1.0)
            : UIColor(red: 0.97, green: 0.97, blue: 0.98, alpha: 1.0)
    })
    
    static let themeCardBackground = Color(UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark
            ? UIColor(red: 0.15, green: 0.15, blue: 0.18, alpha: 1.0)
            : UIColor.white
    })
    
    static let themeText = Color(UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark
            ? UIColor.white
            : UIColor.black
    })
    
    static let themeSecondaryText = Color(UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark
            ? UIColor(red: 0.7, green: 0.7, blue: 0.7, alpha: 1.0)
            : UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1.0)
    })
    
    static let themeBorder = Color(UIColor { traitCollection in
        traitCollection.userInterfaceStyle == .dark
            ? UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0)
            : UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
    })
}

// 视图扩展，用于应用主题
extension View {
    func themeBackground() -> some View {
        self.background(Color.themeBackground)
    }
    
    func themeCardBackground() -> some View {
        self.background(Color.themeCardBackground)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}