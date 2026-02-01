#!/bin/bash

# Script to create the recommended asset structure for OneCup app
# Run this script from the OneCup project root directory

PROJECT_ROOT="/Users/liangmingzhe/Documents/Code/iOS/OneCup/OneCup/OneCup"

echo "Creating asset structure for OneCup app..."

# Create directory structure
mkdir -p "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/record.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/stats.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/history.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/profile.imageset"

mkdir -p "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/coffee.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/tea.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/milktea.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/juice.imageset"

mkdir -p "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/add.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/edit.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/delete.imageset"
mkdir -p "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/settings.imageset"

# Create Contents.json for each imageset
cat > "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/record.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/stats.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/history.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/TabBarIcons/profile.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/coffee.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/tea.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/milktea.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/DrinkIcons/juice.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/add.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/edit.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/delete.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

cat > "$PROJECT_ROOT/Assets.xcassets/ButtonIcons/settings.imageset/Contents.json" << EOF
{
  "images" : [
    {
      "idiom" : "universal",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "scale" : "3x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
EOF

echo "Asset structure created successfully!"
echo "Now you can:"
echo "1. Download icons from iconfont.cn"
echo "2. Place the icon files in the corresponding .imageset folders"
echo "3. Update the Contents.json files to reference your icon filenames"
echo "4. Follow the instructions in ICON_UPDATE_GUIDE.md to update the UI components"