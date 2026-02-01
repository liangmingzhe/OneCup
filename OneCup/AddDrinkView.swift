//
//  AddDrinkView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct AddDrinkView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    @StateObject private var viewModel = AddDrinkViewModel()
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("基本信息")) {
                    TextField("饮品名称", text: $viewModel.name)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("类型")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHGrid(rows: [GridItem(.flexible())], spacing: 8) {
                                ForEach(DrinkType.allCases) { type in
                                    HStack {
                                        Image(systemName: type.icon)
                                            .foregroundColor(.orange)
                                        Text(type.rawValue)
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(viewModel.selectedType == type ? Color.orange.opacity(0.2) : Color.gray.opacity(0.1))
                                    .foregroundColor(viewModel.selectedType == type ? .orange : .primary)
                                    .cornerRadius(8)
                                    .onTapGesture {
                                        viewModel.selectedType = type
                                    }
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                    
                    TextField("店铺名称", text: $viewModel.shop)
                }
                
                Section(header: Text("规格")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("甜度")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHGrid(rows: [GridItem(.flexible())], spacing: 8) {
                                ForEach(SweetnessLevel.allCases) { level in
                                    Text(level.rawValue)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(viewModel.selectedSweetness == level ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                                        .foregroundColor(viewModel.selectedSweetness == level ? .blue : .primary)
                                        .cornerRadius(8)
                                        .onTapGesture {
                                            viewModel.selectedSweetness = level
                                        }
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("温度")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHGrid(rows: [GridItem(.flexible())], spacing: 8) {
                                ForEach(TemperatureLevel.allCases) { temp in
                                    Text(temp.rawValue)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(viewModel.selectedTemperature == temp ? Color.red.opacity(0.2) : Color.gray.opacity(0.1))
                                        .foregroundColor(viewModel.selectedTemperature == temp ? .red : .primary)
                                        .cornerRadius(8)
                                        .onTapGesture {
                                            viewModel.selectedTemperature = temp
                                        }
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("容量")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHGrid(rows: [GridItem(.flexible())], spacing: 8) {
                                ForEach(SizeLevel.allCases) { size in
                                    Text(size.rawValue)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(viewModel.selectedSize == size ? Color.green.opacity(0.2) : Color.gray.opacity(0.1))
                                        .foregroundColor(viewModel.selectedSize == size ? .green : .primary)
                                        .cornerRadius(8)
                                        .onTapGesture {
                                            viewModel.selectedSize = size
                                        }
                                }
                            }
                            .padding(.vertical, 8)
                        }
                    }
                    
                    TextField("配料（逗号分隔）", text: $viewModel.toppings)
                }
                
                Section(header: Text("评价")) {
                    HStack {
                        Text("价格")
                        Spacer()
                        TextField("0.00", value: $viewModel.price, formatter: NumberFormatter())
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                    }
                    
                    HStack {
                        Text("评分")
                        Spacer()
                        RatingView(rating: $viewModel.rating)
                    }
                    
                    TextField("备注", text: $viewModel.notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("添加饮品")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        saveDrink()
                    }
                    .disabled(viewModel.name.isEmpty || viewModel.shop.isEmpty)
                }
            }
            .themeBackground() // 应用主题背景
        }
    }
    
    private func saveDrink() {
        let newDrink = Drink(
            name: viewModel.name,
            type: viewModel.selectedType,
            shop: viewModel.shop,
            purchaseDate: Date(),
            sweetness: viewModel.selectedSweetness,
            temperature: viewModel.selectedTemperature,
            size: viewModel.selectedSize,
            toppings: viewModel.toppings.components(separatedBy: ",").filter { !$0.isEmpty },
            price: viewModel.price,
            rating: viewModel.rating,
            notes: viewModel.notes,
            location: nil,
            photo: nil
        )
        
        drinkDataStore.addDrink(newDrink)
        presentationMode.wrappedValue.dismiss()
    }
}

struct RatingView: View {
    @Binding var rating: Int
    let maxRating = 5
    
    var body: some View {
        HStack {
            ForEach(1...maxRating, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .foregroundColor(index <= rating ? .orange : .secondary)
                    .onTapGesture {
                        rating = index
                    }
            }
        }
    }
}

class AddDrinkViewModel: ObservableObject {
    @Published var name = ""
    @Published var selectedType = DrinkType.milkTea
    @Published var shop = ""
    @Published var selectedSweetness = SweetnessLevel.medium
    @Published var selectedTemperature = TemperatureLevel.cold
    @Published var selectedSize = SizeLevel.medium
    @Published var toppings = ""
    @Published var price: Double = 0.0
    @Published var rating = 3
    @Published var notes = ""
}

struct AddDrinkView_Previews: PreviewProvider {
    static var previews: some View {
        AddDrinkView()
            .environmentObject(DrinkDataStore())
    }
}