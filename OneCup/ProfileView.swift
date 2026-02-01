//
//  ProfileView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    @State private var showingSettings = false
    @State private var showingAvatarEditor = false
    
    // 获取用户名首字母的辅助函数
    private func getInitials(from name: String) -> String {
        let components = name.components(separatedBy: " ")
        var initials = ""
        
        for component in components {
            if let firstChar = component.first {
                initials += String(firstChar)
                if initials.count >= 2 { break } // 只取前两个字符
            }
        }
        
        return initials.isEmpty ? "?" : initials.uppercased()
    }
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("个人资料")) {
                    HStack {
                        // 用户头像 - 如果设置了头像则显示，否则显示默认头像
                        if let userAvatar = drinkDataStore.preferences.userAvatar {
                            // 如果头像以"image://"开头，则认为是本地图片
                            if userAvatar.hasPrefix("image://") {
                                Image(userAvatar.replacingOccurrences(of: "image://", with: ""))
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                                    .overlay(
                                        Circle()
                                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                    )
                            } else {
                                // 否则可能是URL或占位符文本
                                Text(getInitials(from: drinkDataStore.preferences.userName ?? "记一杯用户"))
                                    .font(.title2)
                                    .fontWeight(.semibold)
                                    .frame(width: 60, height: 60)
                                    .background(Color.orange.opacity(0.2))
                                    .clipShape(Circle())
                            }
                        } else {
                            // 默认头像
                            Text(getInitials(from: drinkDataStore.preferences.userName ?? "记一杯用户"))
                                .font(.title2)
                                .fontWeight(.semibold)
                                .frame(width: 60, height: 60)
                                .background(Color.orange.opacity(0.2))
                                .clipShape(Circle())
                        }
                        
                        VStack(alignment: .leading) {
                            Text(drinkDataStore.preferences.userName ?? "记一杯用户")
                                .font(.headline)
                            Text(drinkDataStore.preferences.userBio ?? "欢迎使用饮品记录助手")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        
                        // 添加编辑头像按钮
                        Button(action: {
                            showingAvatarEditor = true
                        }) {
                            Image(systemName: "camera")
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                Section(header: Text("目标设置")) {
                    HStack {
                        Image(systemName: "cup.and.saucer.fill")
                            .foregroundColor(.orange)
                        Text("每周饮品目标")
                        Spacer()
                        Text("\(drinkDataStore.preferences.weeklyDrinkGoal) 杯")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Image(systemName: "drop.fill")
                            .foregroundColor(.red)
                        Text("每周糖分限制")
                        Spacer()
                        Text("\(Int(drinkDataStore.preferences.weeklySugarLimit)) g")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Image(systemName: "bolt.fill")
                            .foregroundColor(.blue)
                        Text("每周咖啡因限制")
                        Spacer()
                        Text("\(Int(drinkDataStore.preferences.weeklyCaffeineLimit)) mg")
                            .foregroundColor(.secondary)
                    }
                    
                    Button(action: {
                        showingSettings = true
                    }) {
                        HStack {
                            Image(systemName: "gear")
                                .foregroundColor(.gray)
                            Text("编辑目标")
                        }
                    }
                }
                
                Section(header: Text("应用信息")) {
                    HStack {
                        Image(systemName: "app.badge.fill")
                            .foregroundColor(.green)
                        Text("版本")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Image(systemName: "doc.plaintext.fill")
                            .foregroundColor(.blue)
                        Text("数据记录")
                        Spacer()
                        Text("\(drinkDataStore.drinks.count) 条")
                            .foregroundColor(.secondary)
                    }
                }
                
                Section {
                    Button {
                        drinkDataStore.clearAllData()
                    } label: {
                        HStack {
                            Image(systemName: "trash.fill")
                                .foregroundColor(.red)
                            Text("清除所有数据")
                        }
                    }
                    .foregroundColor(.red)
                    .alert("确认清除", isPresented: Binding(
                        get: { drinkDataStore.showingClearAlert },
                        set: { drinkDataStore.showingClearAlert = $0 }
                    )) {
                        Button("清除", role: .destructive) {
                            drinkDataStore.performClearData()
                        }
                        Button("取消", role: .cancel) { }
                    } message: {
                        Text("此操作将永久删除所有饮品记录和设置，且无法恢复。确定继续吗？")
                    }
                }
            }
            .navigationTitle("我的")
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
            .sheet(isPresented: $showingAvatarEditor) {
                AvatarEditorView()
                    .environmentObject(drinkDataStore)
            }
            .themeBackground() // 应用主题背景
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
            .environmentObject(DrinkDataStore())
    }
}