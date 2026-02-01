//
//  EditDrinkView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct EditDrinkView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var drinkDataStore: DrinkDataStore
    @State private var editedDrink: Drink
    @State private var showingDeleteAlert = false
    
    init(drink: Drink, drinkDataStore: DrinkDataStore) {
        self._editedDrink = State(initialValue: drink)
        self.drinkDataStore = drinkDataStore
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("基本信息")) {
                    TextField("饮品名称", text: $editedDrink.name)
                    TextField("店铺名称", text: $editedDrink.shop)
                    
                    Picker("饮品类型", selection: $editedDrink.type) {
                        ForEach(DrinkType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    HStack {
                        Text("评分")
                        Spacer()
                        HStack {
                            ForEach(1...5, id: \.self) { index in
                                Image(systemName: index <= editedDrink.rating ? "star.fill" : "star")
                                    .foregroundColor(.orange)
                                    .onTapGesture {
                                        editedDrink.rating = index
                                    }
                            }
                        }
                    }
                }
                
                Section(header: Text("规格")) {
                    Picker("甜度", selection: $editedDrink.sweetness) {
                        ForEach(SweetnessLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    Picker("温度", selection: $editedDrink.temperature) {
                        ForEach(TemperatureLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    Picker("大小", selection: $editedDrink.size) {
                        ForEach(SizeLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    
                    TextField("价格", value: $editedDrink.price, formatter: NumberFormatter())
                        .keyboardType(.decimalPad)
                }
                
                Section(header: Text("附加选项")) {
                    Toggle("含咖啡因", isOn: Binding(
                        get: { editedDrink.toppings.contains("咖啡因") },
                        set: { caffeine in
                            if caffeine && !editedDrink.toppings.contains("咖啡因") {
                                editedDrink.toppings.append("咖啡因")
                            } else if !caffeine && editedDrink.toppings.contains("咖啡因") {
                                editedDrink.toppings.removeAll { $0 == "咖啡因" }
                            }
                        }
                    ))
                    
                    Toggle("含糖", isOn: Binding(
                        get: { editedDrink.toppings.contains("糖") },
                        set: { sugar in
                            if sugar && !editedDrink.toppings.contains("糖") {
                                editedDrink.toppings.append("糖")
                            } else if !sugar && editedDrink.toppings.contains("糖") {
                                editedDrink.toppings.removeAll { $0 == "糖" }
                            }
                        }
                    ))
                    
                    TextField("备注", text: $editedDrink.notes)
                }
            }
            .navigationTitle("编辑饮品")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Button("删除") {
                            showingDeleteAlert = true
                        }
                        .foregroundColor(.red)
                        
                        Button("保存") {
                            drinkDataStore.updateDrink(editedDrink)
                            presentationMode.wrappedValue.dismiss()
                        }
                        .disabled(editedDrink.name.isEmpty || editedDrink.shop.isEmpty)
                    }
                }
            }
            .alert("确认删除", isPresented: $showingDeleteAlert) {
                Button("删除", role: .destructive) {
                    drinkDataStore.deleteDrink(at: IndexSet(integer: drinkDataStore.drinks.firstIndex { $0.id == editedDrink.id }!))
                    presentationMode.wrappedValue.dismiss()
                }
                Button("取消", role: .cancel) { }
            }
            .themeBackground() // 应用主题背景
        }
    }
}