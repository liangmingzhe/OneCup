//
//  RecordView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct RecordView: View {
    @StateObject private var viewModel = RecordViewModel()
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    
    var body: some View {
        NavigationView {
            VStack {
                VStack {
                    Text("今天喝了什么?")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.bottom)
                    
                    Text("记录您的每一次饮品体验")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
                
                VStack {
                    Button(action: {
                        viewModel.isPresentingAddView = true
                    }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                            Text("添加饮品记录")
                                .font(.title3)
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .sheet(isPresented: $viewModel.isPresentingAddView) {
                        AddDrinkView()
                    }
                    
                    Spacer()
                }
                .padding(.horizontal)
                
                VStack {
                    Text("最近记录")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
                    RecentDrinksView()
                        .environmentObject(drinkDataStore)
                        .frame(height: 200)
                }
            }
            .navigationTitle("记一杯")
            .themeBackground() // 应用主题背景
        }
    }
}

class RecordViewModel: ObservableObject {
    @Published var isPresentingAddView = false
}

struct RecentDrinksView: View {
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    
    private var recentDrinks: [Drink] {
        let sevenDaysAgo = Calendar.current.startOfDay(for: Date().addingTimeInterval(-7*86400))
        return drinkDataStore.drinks.filter { $0.purchaseDate >= sevenDaysAgo }
            .sorted { $0.purchaseDate > $1.purchaseDate }
            .prefix(5)
            .map { $0 }
    }
    
    var body: some View {
        if !recentDrinks.isEmpty {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(recentDrinks, id: \.id) { drink in
                        RecentDrinkCard(drink: drink)
                    }
                }
                .padding(.horizontal)
            }
        } else {
            Text("暂无近期记录")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(.systemGray6))
                .cornerRadius(12)
        }
    }
}

struct RecentDrinkCard: View {
    let drink: Drink
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(drink.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                
                Spacer()
                
                Text(String(repeating: "★", count: drink.rating))
                    .font(.caption)
                    .foregroundColor(.orange)
            }
            
            Text(drink.shop)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(1)
            
            HStack {
                Text("\(drink.type.rawValue) • \(drink.size.rawValue)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text("¥\(drink.price, specifier: "%.2f")")
                    .font(.caption)
                    .fontWeight(.semibold)
            }
        }
        .frame(width: 150, alignment: .leading)
        .padding()
        .background(Color.themeCardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.themeBorder, lineWidth: 0.5)
        )
    }
}

struct RecordView_Previews: PreviewProvider {
    static var previews: some View {
        RecordView()
            .environmentObject(DrinkDataStore())
    }
}