//
//  ContentView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var drinkDataStore = DrinkDataStore()
    
    var body: some View {
        TabView {
            RecordView()
                .environmentObject(drinkDataStore)
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text("记录")
                }
            
            StatsView()
                .environmentObject(drinkDataStore)
                .tabItem {
                    Image(systemName: "chart.bar.fill")
                    Text("统计")
                }
            
            HistoryView()
                .environmentObject(drinkDataStore)
                .tabItem {
                    Image(systemName: "clock.arrow.circlepath")
                    Text("历史")
                }
            
            ProfileView()
                .environmentObject(drinkDataStore)
                .tabItem {
                    Image(systemName: "person.crop.circle.fill")
                    Text("我的")
                }
        }
        .accentColor(.orange)
        .environmentObject(drinkDataStore)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}