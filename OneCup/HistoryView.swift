//
//  HistoryView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    
    var body: some View {
        NavigationView {
            List {
                ForEach(drinkDataStore.drinks.sorted { $0.purchaseDate > $1.purchaseDate }, id: \.id) { drink in
                    DrinkRowView(drink: drink)
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("历史记录")
            .refreshable {
                // 可以添加下拉刷新逻辑
            }
            .themeBackground() // 应用主题背景
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        drinkDataStore.deleteDrink(at: offsets)
    }
}

struct DrinkRowView: View {
    let drink: Drink
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    @State private var showingEditView = false
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(drink.name)
                        .font(.headline)
                    Spacer()
                    Text(String(repeating: "★", count: drink.rating))
                        .font(.caption)
                        .foregroundColor(.orange)
                }
                
                HStack {
                    Text(drink.shop)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text(DateFormatter.localizedString(from: drink.purchaseDate, dateStyle: .short, timeStyle: .none))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("\(drink.type.rawValue) • \(drink.size.rawValue) • \(drink.sweetness.rawValue)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("¥\(drink.price, specifier: "%.2f")")
                        .font(.caption)
                        .fontWeight(.semibold)
                }
            }
        }
        .padding(.vertical, 2)
        .contentShape(Rectangle()) // Make entire row tappable
        .onTapGesture {
            showingEditView = true
        }
        .sheet(isPresented: $showingEditView) {
            EditDrinkView(drink: drink, drinkDataStore: drinkDataStore)
        }
    }
}

struct HistoryView_Previews: PreviewProvider {
    static var previews: some View {
        HistoryView()
            .environmentObject(DrinkDataStore())
    }
}