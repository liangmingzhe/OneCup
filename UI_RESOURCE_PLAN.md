# OneCup UI Resource Update Plan

## Current Asset Structure
- Assets.xcassets/
  - AppIcon.appiconset/ (1024x1024 universal icon)
  - AccentColor.colorset
  - Contents.json

## Recommended New Asset Structure
After downloading icons from iconfont.cn, organize them as follows:

```
Assets.xcassets/
├── AppIcon.appiconset/           # Current app icon
├── AccentColor.colorset/         # Current accent color
├── TabBarIcons/                  # New folder for tab bar icons
│   ├── record.imageset/
│   │   ├── record.pdf (or PNG variants)
│   │   └── Contents.json
│   ├── stats.imageset/
│   │   ├── stats.pdf (or PNG variants)
│   │   └── Contents.json
│   ├── history.imageset/
│   │   ├── history.pdf (or PNG variants)
│   │   └── Contents.json
│   └── profile.imageset/
│       ├── profile.pdf (or PNG variants)
│       └── Contents.json
├── DrinkIcons/                   # New folder for drink-related icons
│   ├── coffee.symbolset/         # SF Symbols format
│   ├── tea.symbolset/
│   ├── milktea.symbolset/
│   └── juice.symbolset/
├── ButtonIcons/                  # New folder for button icons
│   ├── add.imageset/
│   ├── edit.imageset/
│   ├── delete.imageset/
│   └── settings.imageset/
└── Contents.json
```

## UI Component Updates Needed

### 1. Tab Bar Icons
- Current: Uses default SF Symbols
- Update with: Custom icons from iconfont.cn
- Target: ContentView.swift tab items

### 2. Toolbar Icons
- Current: Uses default SF Symbols
- Update with: Custom icons for add/edit/delete actions
- Target: AddDrinkView.swift, HistoryView.swift, EditDrinkView.swift

### 3. Category Icons
- Current: Text-only category selection
- Update with: Visual icons for drink categories
- Target: AddDrinkView.swift drink type selection

## Implementation Steps

### Step 1: Prepare Assets
1. Download suitable icons from iconfont.cn
2. Convert to appropriate sizes (recommended 20x20, 24x24, 25x25, 30x30, 32x32, 40x40, 60x60, 76x76, 83.5x83.5, 1024x1024)
3. Place in organized asset catalog structure

### Step 2: Update SwiftUI Views
1. Replace SF Symbol references with named image references
2. Ensure accessibility labels remain intact
3. Test across different screen sizes

### Step 3: Test Across Devices
1. Verify icons appear correctly on all targeted devices
2. Ensure dark/light mode compatibility
3. Confirm accessibility features work properly

## Specific UI Components to Update

### ContentView.swift (Tab Bar)
Replace current SF Symbols with custom icons:
```swift
// Current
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

// Should become
TabView {
    RecordView()
        .tabItem {
            Image("record") // Custom icon
            Text("记录")
        }
    StatsView()
        .tabItem {
            Image("stats") // Custom icon
            Text("统计")
        }
    HistoryView()
        .tabItem {
            Image("history") // Custom icon
            Text("历史")
        }
    ProfileView()
        .tabItem {
            Image("profile") // Custom icon
            Text("我的")
        }
}
```

### AddDrinkView.swift (Drink Type Selection)
Replace text-based selectors with icon-based ones for drink categories.

### Other Views
Update any other places where SF Symbols are used with custom icons.

## Accessibility Considerations
- Maintain proper accessibility labels
- Ensure sufficient contrast ratios
- Provide alternative text for visual elements