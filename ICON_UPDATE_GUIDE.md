# OneCup App Icon Update Guide

## Overview
This guide explains how to update the OneCup app's UI icons using resources downloaded from iconfont.cn.

## Prerequisites
1. Download desired icons from iconfont.cn using the account: 17681888581
2. Ensure icons are in vector format (SVG) or high-resolution PNG (at least 1024x1024)
3. Organize icons according to the planned structure

## Step-by-Step Instructions

### Step 1: Prepare Icon Files
1. Download icons from iconfont.cn
2. Save each icon in multiple resolutions:
   - For tab bar icons: 25x25, 25x25@2x, 25x25@3x, 30x30, 30x30@2x, 30x30@3x, 40x40, 40x40@2x, 40x40@3x
   - For general UI icons: 20x20, 20x20@2x, 20x20@3x, 24x24, 24x24@2x, 24x24@3x, 28x28, 28x28@2x, 28x28@3x, 32x32, 32x32@2x, 32x32@3x
   - For larger icons: 40x40, 40x40@2x, 40x40@3x, 60x60, 60x60@2x, 60x60@3x

### Step 2: Create Asset Catalog Structure
In the Assets.xcassets folder, create the following structure:
```
Assets.xcassets/
├── TabBarIcons/
│   ├── record.imageset/
│   ├── stats.imageset/
│   ├── history.imageset/
│   └── profile.imageset/
├── DrinkIcons/
│   ├── coffee.imageset/
│   ├── tea.imageset/
│   ├── milktea.imageset/
│   └── juice.imageset/
└── ButtonIcons/
    ├── add.imageset/
    ├── edit.imageset/
    └── delete.imageset/
```

### Step 3: Update SwiftUI Views

#### ContentView.swift
Replace SF Symbols with custom images:

```swift
// Before
TabView {
    RecordView()
        .tabItem {
            Label("记录", systemImage: "plus.circle")
        }
    StatsView()
        .tabItem {
            Label("统计", systemImage: "chart.bar")
        }
    HistoryView()
        .tabItem {
            Label("历史", systemImage: "clock")
        }
    ProfileView()
        .tabItem {
            Label("我的", systemImage: "person")
        }
}

// After
TabView {
    RecordView()
        .tabItem {
            Image("record")
            Text("记录")
        }
    StatsView()
        .tabItem {
            Image("stats")
            Text("统计")
        }
    HistoryView()
        .tabItem {
            Image("history")
            Text("历史")
        }
    ProfileView()
        .tabItem {
            Image("profile")
            Text("我的")
        }
}
```

#### AddDrinkView.swift
Update drink type selection with icons:

```swift
// Before
Picker("饮品类型", selection: $selectedDrinkType) {
    ForEach(DrinkType.allCases, id: \\..rawValue) { type in
        Text(type.rawValue).tag(type)
    }
}

// After - with icon support
LazyVGrid(columns: columns) {
    ForEach(DrinkType.allCases, id: \\..rawValue) { type in
        VStack {
            Image(type.iconName) // iconName property added to DrinkType
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
            Text(type.rawValue)
                .font(.caption)
        }
        .onTapGesture {
            selectedDrinkType = type
        }
        .padding()
        .background(selectedDrinkType == type ? Color.blue.opacity(0.2) : Color.clear)
        .cornerRadius(8)
    }
}
```

### Step 4: Update Data Models
Add icon names to your data models:

```swift
// In your DrinkModel.swift or similar
enum DrinkType: String, CaseIterable {
    case coffee = "咖啡"
    case tea = "茶"
    case milkTea = "奶茶"
    case juice = "果汁"
    
    var iconName: String {
        switch self {
        case .coffee:
            return "coffee"
        case .tea:
            return "tea"
        case .milkTea:
            return "milktea"
        case .juice:
            return "juice"
        }
    }
}
```

### Step 5: Testing
1. Verify icons appear correctly in all app views
2. Test in both light and dark mode
3. Confirm accessibility features work with new icons
4. Check icon rendering on different device sizes

## Best Practices
- Use PDF vectors when possible for crisp rendering at all sizes
- Maintain consistent visual style across all icons
- Ensure sufficient contrast for accessibility
- Test icons in both light and dark modes
- Keep file sizes reasonable to minimize app size impact

## Troubleshooting
- If icons don't appear, verify the image names match exactly in the asset catalog
- Check that images are properly added to the asset catalog
- Ensure images are included in the app bundle
- Verify that the correct image names are used in SwiftUI code