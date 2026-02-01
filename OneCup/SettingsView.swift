//
//  SettingsView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    @State private var weeklyDrinkGoal: Int
    @State private var weeklySugarLimit: Double
    @State private var weeklyCaffeineLimit: Double
    @State private var userName: String
    @State private var userBio: String
    
    init() {
        let prefs = UserPreferences.default // 获取默认值
        _weeklyDrinkGoal = State(initialValue: prefs.weeklyDrinkGoal)
        _weeklySugarLimit = State(initialValue: prefs.weeklySugarLimit)
        _weeklyCaffeineLimit = State(initialValue: prefs.weeklyCaffeineLimit)
        _userName = State(initialValue: prefs.userName ?? "记一杯用户")
        _userBio = State(initialValue: prefs.userBio ?? "欢迎使用饮品记录助手")
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("个人资料")) {
                    HStack {
                        Text("昵称")
                        Spacer()
                        TextField("输入昵称", text: $userName)
                    }
                    
                    HStack {
                        Text("简介")
                        Spacer()
                        TextField("个人简介", text: $userBio)
                    }
                }
                
                Section(header: Text("饮品目标")) {
                    Stepper("每周饮品目标: \(weeklyDrinkGoal) 杯", value: $weeklyDrinkGoal, in: 1...21)
                }
                
                Section(header: Text("健康限制")) {
                    HStack {
                        Text("每周糖分限制")
                        Spacer()
                        TextField("克", value: $weeklySugarLimit, formatter: NumberFormatter())
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                    }
                    
                    HStack {
                        Text("每周咖啡因限制")
                        Spacer()
                        TextField("毫克", value: $weeklyCaffeineLimit, formatter: NumberFormatter())
                            .multilineTextAlignment(.trailing)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section(header: Text("目标说明")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("• 饮品目标: 每周计划饮用的杯数")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("• 糖分限制: 推荐每周不超过100g")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("• 咖啡因限制: 推荐每周不超过400mg")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("个人设置")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("保存") {
                        let newPreferences = UserPreferences(
                            weeklyDrinkGoal: weeklyDrinkGoal,
                            weeklySugarLimit: weeklySugarLimit,
                            weeklyCaffeineLimit: weeklyCaffeineLimit,
                            userAvatar: drinkDataStore.preferences.userAvatar, // 保留原头像
                            userName: userName,
                            userBio: userBio
                        )
                        drinkDataStore.updatePreferences(newPreferences)
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
            .themeBackground() // 应用主题背景
        }
        .onAppear {
            // 当视图出现时，加载当前的偏好设置
            weeklyDrinkGoal = drinkDataStore.preferences.weeklyDrinkGoal
            weeklySugarLimit = drinkDataStore.preferences.weeklySugarLimit
            weeklyCaffeineLimit = drinkDataStore.preferences.weeklyCaffeineLimit
            userName = drinkDataStore.preferences.userName ?? "记一杯用户"
            userBio = drinkDataStore.preferences.userBio ?? "欢迎使用饮品记录助手"
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(DrinkDataStore())
    }
}