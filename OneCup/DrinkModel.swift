//
//  DrinkModel.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import Foundation
import CoreLocation
import SwiftUI

// 饮品类型枚举
enum DrinkType: String, CaseIterable, Identifiable {
    var id: String { self.rawValue }
    
    case milkTea = "奶茶"
    case coffee = "咖啡"
    case juice = "果汁"
    case tea = "茶类"
    case yogurt = "酸奶"
    case other = "其他"
    
    var icon: String {
        switch self {
        case .milkTea: return "cup.and.saucer.fill"
        case .coffee: return "cup.and.saucer"
        case .juice: return "leaf.arrow.triangle.circlepath"
        case .tea: return "leaf.filled"
        case .yogurt: return "bottle.fill"
        case .other: return "questionmark.circle.fill"
        }
    }
}

// 甜度级别枚举
enum SweetnessLevel: String, CaseIterable, Identifiable {
    var id: String { self.rawValue }
    
    case none = "无糖"
    case light = "三分"
    case medium = "五分"
    case heavy = "七分"
    case full = "全糖"
}

// 温度级别枚举
enum TemperatureLevel: String, CaseIterable, Identifiable {
    var id: String { self.rawValue }
    
    case hot = "热"
    case warm = "温"
    case cold = "冰"
    case extraCold = "超冰"
}

// 容量级别枚举
enum SizeLevel: String, CaseIterable, Identifiable {
    var id: String { self.rawValue }
    
    case small = "小杯"
    case medium = "中杯"
    case large = "大杯"
    case extraLarge = "超大杯"
}

// 饮品数据模型
struct Drink: Identifiable {
    var id = UUID()
    var name: String
    var type: DrinkType
    var shop: String
    var purchaseDate: Date
    var sweetness: SweetnessLevel
    var temperature: TemperatureLevel
    var size: SizeLevel
    var toppings: [String]
    var price: Double
    var rating: Int
    var notes: String
    var location: CLLocationCoordinate2D?
    var photo: Data?
    
    var estimatedSugar: Double {
        var baseSugar: Double = 0
        switch type {
        case .milkTea: baseSugar = 45
        case .coffee: baseSugar = 5
        case .juice: baseSugar = 25
        case .tea: baseSugar = 0
        case .yogurt: baseSugar = 20
        case .other: baseSugar = 15
        }
        
        switch sweetness {
        case .none: return 0
        case .light: return baseSugar * 0.3
        case .medium: return baseSugar * 0.5
        case .heavy: return baseSugar * 0.7
        case .full: return baseSugar
        }
    }
    
    var estimatedCaffeine: Double {
        switch type {
        case .coffee: return 95 // mg
        case .milkTea: return 25 // mg
        case .tea: return 20 // mg
        default: return 0
        }
    }
}