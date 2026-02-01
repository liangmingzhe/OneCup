//
//  DrinkDataStore.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import Foundation
import SwiftUI
import CoreLocation

// 数据存储管理器，使用UserDefaults存储数据
class DrinkDataStore: ObservableObject {
    @Published var drinks: [Drink] = []
    @Published var preferences: UserPreferences = UserPreferences.default
    @Published var showingClearAlert = false
    private let drinksKey = "SavedDrinks"
    private let preferencesKey = "UserPreferences"
    
    init() {
        loadDrinks()
        loadPreferences()
    }
    
    func addDrink(_ drink: Drink) {
        drinks.append(drink)
        saveDrinks()
    }
    
    func updateDrink(_ drink: Drink) {
        if let index = drinks.firstIndex(where: { $0.id == drink.id }) {
            drinks[index] = drink
            saveDrinks()
        }
    }
    
    func deleteDrink(at indexSet: IndexSet) {
        drinks.remove(atOffsets: indexSet)
        saveDrinks()
    }
    
    func updatePreferences(_ newPreferences: UserPreferences) {
        preferences = newPreferences
        savePreferences()
    }
    
    func clearAllData() {
        showingClearAlert = true
    }
    
    func performClearData() {
        drinks.removeAll()
        preferences = UserPreferences.default
        saveDrinks()
        savePreferences()
        showingClearAlert = false
    }
    
    private func saveDrinks() {
        if let encoded = try? JSONEncoder().encode(drinks) {
            UserDefaults.standard.set(encoded, forKey: drinksKey)
        }
    }
    
    private func loadDrinks() {
        if let data = UserDefaults.standard.data(forKey: drinksKey),
           let decoded = try? JSONDecoder().decode([Drink].self, from: data) {
            drinks = decoded
        }
    }
    
    private func savePreferences() {
        if let encoded = try? JSONEncoder().encode(preferences) {
            UserDefaults.standard.set(encoded, forKey: preferencesKey)
        }
    }
    
    private func loadPreferences() {
        if let data = UserDefaults.standard.data(forKey: preferencesKey),
           let decoded = try? JSONDecoder().decode(UserPreferences.self, from: data) {
            preferences = decoded
        } else {
            preferences = UserPreferences.default
        }
    }
}

// 用户偏好设置模型
struct UserPreferences: Codable {
    var weeklyDrinkGoal: Int
    var weeklySugarLimit: Double
    var weeklyCaffeineLimit: Double
    var userAvatar: String?  // 用户头像标识符
    var userName: String?    // 用户姓名
    var userBio: String?     // 用户简介
    
    static let `default` = UserPreferences(
        weeklyDrinkGoal: 7,
        weeklySugarLimit: 100.0,
        weeklyCaffeineLimit: 400.0,
        userAvatar: nil,
        userName: "记一杯用户",
        userBio: "欢迎使用饮品记录助手"
    )
}

// 扩展Drink结构体以支持Codable协议
extension Drink: Codable {
    enum CodingKeys: String, CodingKey {
        case id, name, type, shop, purchaseDate, sweetness, temperature, size, toppings, price, rating, notes, locationLatitude, locationLongitude
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        let typeRawValue = try container.decode(String.self, forKey: .type)
        type = DrinkType(rawValue: typeRawValue) ?? .other
        shop = try container.decode(String.self, forKey: .shop)
        purchaseDate = try container.decode(Date.self, forKey: .purchaseDate)
        let sweetnessRawValue = try container.decode(String.self, forKey: .sweetness)
        sweetness = SweetnessLevel(rawValue: sweetnessRawValue) ?? .medium
        let temperatureRawValue = try container.decode(String.self, forKey: .temperature)
        temperature = TemperatureLevel(rawValue: temperatureRawValue) ?? .cold
        let sizeRawValue = try container.decode(String.self, forKey: .size)
        size = SizeLevel(rawValue: sizeRawValue) ?? .medium
        toppings = try container.decode([String].self, forKey: .toppings)
        price = try container.decode(Double.self, forKey: .price)
        rating = try container.decode(Int.self, forKey: .rating)
        notes = try container.decode(String.self, forKey: .notes)
        
        // 位置信息
        if let lat = try? container.decode(Double.self, forKey: .locationLatitude),
           let lon = try? container.decode(Double.self, forKey: .locationLongitude) {
            location = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        } else {
            location = nil
        }
        
        // 照片数据
        photo = nil // 简化处理，不保存照片到UserDefaults
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(type.rawValue, forKey: .type)
        try container.encode(shop, forKey: .shop)
        try container.encode(purchaseDate, forKey: .purchaseDate)
        try container.encode(sweetness.rawValue, forKey: .sweetness)
        try container.encode(temperature.rawValue, forKey: .temperature)
        try container.encode(size.rawValue, forKey: .size)
        try container.encode(toppings, forKey: .toppings)
        try container.encode(price, forKey: .price)
        try container.encode(rating, forKey: .rating)
        try container.encode(notes, forKey: .notes)
        
        // 位置信息编码
        if let loc = location {
            try container.encode(loc.latitude, forKey: .locationLatitude)
            try container.encode(loc.longitude, forKey: .locationLongitude)
        }
    }
}

// 为CLLocationCoordinate2D添加Codable支持
extension CLLocationCoordinate2D: Codable {
    enum CodingKeys: String, CodingKey {
        case latitude, longitude
    }
    
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let lat = try container.decode(Double.self, forKey: .latitude)
        let lon = try container.decode(Double.self, forKey: .longitude)
        self.init(latitude: lat, longitude: lon)
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(latitude, forKey: .latitude)
        try container.encode(longitude, forKey: .longitude)
    }
}