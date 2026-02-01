//
//  StatsView.swift
//  OneCup
//
//  Created by 梁明哲 on 2026/2/1.
//

import SwiftUI
import Charts

struct StatsView: View {
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    
    private var recentDrinks: [Drink] {
        let sevenDaysAgo = Calendar.current.startOfDay(for: Date().addingTimeInterval(-7*86400))
        return drinkDataStore.drinks.filter { $0.purchaseDate >= sevenDaysAgo }
    }
    
    private var allDrinks: [Drink] {
        return drinkDataStore.drinks
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 本周摘要
                    SummaryCard(recentDrinks: recentDrinks, allDrinks: allDrinks)
                    
                    // 饮品类型分布饼图
                    TypeDistributionChart(drinks: recentDrinks)
                    
                    // 月度趋势
                    MonthlyTrendChart(drinks: allDrinks)
                    
                    // 健康指标
                    HealthMetricsCard(recentDrinks: recentDrinks)
                }
                .padding()
            }
            .navigationTitle("统计")
        }
    }
}

struct SummaryCard: View {
    let recentDrinks: [Drink]
    let allDrinks: [Drink]
    @EnvironmentObject var drinkDataStore: DrinkDataStore
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                StatItem(title: "本周", value: "\(recentDrinks.count)", icon: "calendar.week")
                Spacer()
                StatItem(title: "总计", value: "\(allDrinks.count)", icon: "archivebox.fill")
                Spacer()
                StatItem(title: "平均", value: averageRating, icon: "star.fill")
            }
            
            // 显示目标完成进度
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("本周目标")
                        .font(.caption)
                        .foregroundColor(Color.themeSecondaryText)
                    Spacer()
                    Text("\(recentDrinks.count)/\(drinkDataStore.preferences.weeklyDrinkGoal)")
                        .font(.caption)
                        .fontWeight(.medium)
                }
                
                ProgressView(value: progressFraction)
                    .progressViewStyle(LinearProgressViewStyle(tint: .orange))
                    .scaleEffect(y: 0.8)
            }
        }
        .padding()
        .background(Color.themeCardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.themeBorder, lineWidth: 0.5)
        )
    }
    
    private var averageRating: String {
        guard !recentDrinks.isEmpty else { return "0.0" }
        let totalRating = recentDrinks.reduce(0) { sum, drink in
            sum + Double(drink.rating)
        }
        return String(format: "%.1f", totalRating / Double(recentDrinks.count))
    }
    
    private var progressFraction: Double {
        let goal = Double(drinkDataStore.preferences.weeklyDrinkGoal)
        return min(Double(recentDrinks.count) / goal, 1.0)
    }
}

struct StatItem: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .center, spacing: 4) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.orange)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

struct TypeDistributionChart: View {
    let drinks: [Drink]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("饮品类型分布")
                .font(.headline)
            
            if !drinks.isEmpty {
                ZStack {
                    // 饼图
                    Chart {
                        ForEach(typeCounts, id: \.type) { item in
                            SectorMark(
                                angle: .value("Count", item.count),
                                innerRadius: .ratio(0.5),
                                outerRadius: .ratio(0.9)
                            )
                            .foregroundStyle(by: .value("Type", item.type))
                            .cornerRadius(5)
                            .opacity(0.9)
                        }
                    }
                    .frame(height: 200)
                    .chartForegroundStyleScale(domain: Array(typeColors.keys))
                    .chartLegend(position: .bottom, alignment: .center, spacing: 4)
                    
                    // 中心文本
                    VStack {
                        Text("\(drinks.count)")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("总记录")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            } else {
                Text("暂无数据")
                    .frame(maxWidth: .infinity, maxHeight: 200)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            }
        }
    }
    
    private var typeCounts: [(type: String, count: Double)] {
        let grouped = Dictionary(grouping: drinks, by: { $0.type.rawValue })
        return grouped.map { (type: $0.key, count: Double($0.value.count)) }.sorted { $0.count > $1.count }
    }
    
    private var typeColors: [String: Color] {
        let colorPalette: [Color] = [
            .orange, .blue, .red, .green, .purple, .yellow
        ]
        
        var colors: [String: Color] = [:]
        for (index, item) in typeCounts.enumerated() {
            colors[item.type] = colorPalette[index % colorPalette.count]
        }
        return colors
    }
}

struct MonthlyTrendChart: View {
    let drinks: [Drink]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("月度趋势")
                .font(.headline)
            
            if !drinks.isEmpty {
                Chart(drinks, id: \.id) { drink in
                    LineMark(
                        x: .value("Date", drink.purchaseDate),
                        y: .value("Count", 1)
                    )
                    .foregroundStyle(.orange)
                }
                .frame(height: 200)
                .chartXAxis {
                    AxisMarks(values: .stride(by: .day, count: 2)) { _ in
                        AxisGridLine()
                        AxisValueLabel(format: .dateTime.month().day())
                    }
                }
                .chartYAxis {
                    AxisMarks { _ in
                        AxisGridLine()
                        AxisValueLabel()
                    }
                }
            } else {
                Text("暂无数据")
                    .frame(maxWidth: .infinity, maxHeight: 200)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }
        }
    }
}

struct HealthMetricsCard: View {
    let recentDrinks: [Drink]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("健康指标")
                .font(.headline)
            
            HStack {
                HealthMetricCard(
                    title: "估算糖分",
                    value: sugarIntake,
                    unit: "g",
                    icon: "drop.fill",
                    color: .red
                )
                
                HealthMetricCard(
                    title: "估算咖啡因",
                    value: caffeineIntake,
                    unit: "mg",
                    icon: "bolt.fill",
                    color: .blue
                )
            }
        }
    }
    
    private var sugarIntake: String {
        let total = recentDrinks.reduce(0) { sum, drink in
            sum + drink.estimatedSugar
        }
        return String(format: "%.0f", total)
    }
    
    private var caffeineIntake: String {
        let total = recentDrinks.reduce(0) { sum, drink in
            sum + drink.estimatedCaffeine
        }
        return String(format: "%.0f", total)
    }
}

struct HealthMetricCard: View {
    let title: String
    let value: String
    let unit: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Spacer()
            }
            
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            Text(unit)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.themeCardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.themeBorder, lineWidth: 0.5)
        )
    }
}

struct StatsView_Previews: PreviewProvider {
    static var previews: some View {
        StatsView()
            .environmentObject(DrinkDataStore())
    }
}