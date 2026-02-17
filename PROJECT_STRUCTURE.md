# 📂 Complete Project Structure

## Visual Hierarchy

```
K-Pop-Idol-Card-Battle-UI/
│
├── 📚 DOCUMENTATION
│   ├── README.md (this was in workspace root originally)
│   ├── ROBLOX_UI_README.md (comprehensive documentation)
│   ├── INSTALLATION_GUIDE.md (step-by-step setup)
│   └── PROJECT_STRUCTURE.md (this file)
│
├── 🎮 ROBLOX GAME STRUCTURE
│   │
│   ├── ReplicatedStorage/
│   │   │
│   │   ├── Shared/
│   │   │   └── DesignConstants.lua
│   │   │       ├── Rarity Colors (Common → Mythic)
│   │   │       ├── UI Colors & Theme
│   │   │       ├── Animation Timing
│   │   │       ├── Font Sizes
│   │   │       ├── Corner Radius Values
│   │   │       ├── Pity System Counts
│   │   │       └── Grid Layout Settings
│   │   │
│   │   └── Modules/
│   │       └── UI/
│   │           ├── UIController.lua
│   │           │   ├── Screen Management
│   │           │   ├── Navigation System
│   │           │   ├── Blur Effect Control
│   │           │   └── Overlay Management
│   │           │
│   │           ├── UIAnimations.lua
│   │           │   ├── Tween Creation
│   │           │   ├── Fade In/Out
│   │           │   ├── Scale Animations
│   │           │   ├── Slide Transitions
│   │           │   ├── Button Effects
│   │           │   ├── Shake Animation
│   │           │   ├── Rotation
│   │           │   ├── Pulse Glow
│   │           │   ├── Rainbow Gradient
│   │           │   └── Sparkle Effects
│   │           │
│   │           └── UIBuilder.lua
│   │               ├── Frame Creation
│   │               ├── Button Creation
│   │               ├── Text Label Creation
│   │               ├── Card Creation
│   │               ├── Tab Creation
│   │               ├── Scroll Frame Creation
│   │               ├── Timer Creation
│   │               └── Pity Counter Creation
│   │
│   └── StarterGui/
│       └── MainUI/
│           │
│           ├── MainUIScript.lua (LocalScript)
│           │   ├── Initialization
│           │   ├── Navigation Setup
│           │   ├── Button Connections
│           │   └── Event Handlers
│           │
│           ├── MainMenuFrame.lua (ModuleScript)
│           │   ├── Title Display
│           │   ├── 5 Navigation Buttons
│           │   │   ├── 🎴 Battle
│           │   │   ├── 🎰 Summon
│           │   │   ├── 🎒 Inventory
│           │   │   ├── 🛒 Shop
│           │   │   └── 📜 Quests
│           │   └── Version Label
│           │
│           ├── SummonFrame.lua (ModuleScript)
│           │   ├── Header with Title & Back Button
│           │   ├── 3 Banner Tabs
│           │   │   ├── Main Banner
│           │   │   ├── Event Banner (Limited)
│           │   │   └── Standard Banner
│           │   └── Each Banner Contains:
│           │       ├── Featured Card Display
│           │       ├── Countdown Timer
│           │       ├── Rate-Up Label
│           │       ├── Pity Counter (with progress bar)
│           │       ├── Guaranteed Featured Notice
│           │       ├── Pull x1 Button
│           │       └── Pull x10 Button
│           │
│           ├── PackOpeningFrame.lua (ModuleScript)
│           │   ├── Full-Screen Overlay
│           │   ├── Pack Container
│           │   ├── Card Reveal Container
│           │   ├── Animation Sequence:
│           │   │   ├── 1. Screen Darken
│           │   │   ├── 2. Pack Appears
│           │   │   ├── 3. Shake Effect
│           │   │   ├── 4. Flash Light
│           │   │   ├── 5. Card Flip Reveal
│           │   │   └── 6. Rarity Glow Effect
│           │   ├── Rarity-Based Effects:
│           │   │   ├── Common (Gray)
│           │   │   ├── Rare (Blue)
│           │   │   ├── Epic (Purple)
│           │   │   ├── Legendary (Gold + Particles)
│           │   │   └── Mythic (Rainbow + Sparkles + Particles)
│           │   └── Skip Button
│           │
│           ├── InventoryFrame.lua (ModuleScript)
│           │   ├── Header with Title & Back Button
│           │   ├── Filter Bar
│           │   │   ├── Filter Dropdown (All, Common, Rare, etc.)
│           │   │   ├── Sort Dropdown (Power, Level, Newest, Rarity)
│           │   │   └── Card Counter
│           │   ├── Scrolling Grid
│           │   │   ├── 4-Column Layout
│           │   │   ├── Card Thumbnails
│           │   │   └── Rarity Borders
│           │   └── Detail Panel (popup)
│           │       ├── Large Card Image
│           │       ├── Card Name
│           │       ├── Stats Display (HP, Vocal, Dance, Charisma)
│           │       ├── Level & Rarity
│           │       ├── Upgrade Button
│           │       ├── Set Active Button
│           │       └── Close Button
│           │
│           ├── ShopFrame.lua (ModuleScript)
│           │   ├── Header with Title & Back Button
│           │   ├── Currency Display (Gems & Coins)
│           │   ├── 2 Shop Tabs
│           │   │   ├── 💎 Gems Shop
│           │   │   └── 🪙 Coins Shop
│           │   └── Package Frames
│           │       ├── Package Icon
│           │       ├── Amount Display
│           │       ├── Bonus Label
│           │       ├── Special Tags (Popular, Best Value)
│           │       ├── Price Button
│           │       └── Hover Effects
│           │
│           └── BattleFrame.lua (ModuleScript)
│               ├── Header with Title & Back Button
│               ├── Battle Mode Buttons
│               │   ├── PvE Story
│               │   ├── PvP Arena
│               │   └── Raid Boss
│               └── Coming Soon Message
│
└── 🎨 DESIGN SYSTEM REFERENCE
    │
    ├── Color Palette:
    │   ├── Common: #808080 (Gray)
    │   ├── Rare: #4682FF (Blue)
    │   ├── Epic: #9646FF (Purple)
    │   ├── Legendary: #FFD700 (Gold)
    │   ├── Mythic: Rainbow Gradient
    │   ├── Background: #14141E
    │   ├── Panel: #1E1E2D
    │   ├── Accent: #FF6496 (K-Pop Pink)
    │   └── Success/Warning/Error colors
    │
    ├── Typography:
    │   ├── Small: 14px
    │   ├── Normal: 16px
    │   ├── Medium: 18px
    │   ├── Large: 24px
    │   ├── Extra Large: 32px
    │   └── Huge: 48px
    │
    ├── Spacing:
    │   ├── Corner Radius: 8px, 12px, 16px, 24px
    │   ├── Border Thickness: 1px, 2px, 3px, 4px
    │   └── Grid Padding: 10px
    │
    └── Animations:
        ├── Fast: 0.15s
        ├── Normal: 0.3s
        ├── Slow: 0.5s
        ├── Pack Open: 2.0s
        └── Card Reveal: 1.5s
```

## 🔄 Data Flow

```
Player Spawns
    ↓
MainUIScript.lua (LocalScript) Executes
    ↓
Loads All Modules from ReplicatedStorage
    ↓
Creates ScreenGui
    ↓
Calls Frame Creation Modules
    ↓
MainMenuFrame.Create() ← Creates main menu
SummonFrame.Create() ← Creates summon UI
InventoryFrame.Create() ← Creates inventory
ShopFrame.Create() ← Creates shop
BattleFrame.Create() ← Creates battle placeholder
PackOpeningFrame.Create() ← Creates animation overlay
    ↓
UIController.new() ← Initializes navigation
    ↓
Setup Button Connections
    ↓
UI Ready for Player Interaction
```

## 🎯 User Interaction Flow

```
Main Menu
    ├── Click "Summon" → Navigate to Summon Screen
    │       ├── Select Banner Tab
    │       ├── Click "Pull x1" or "Pull x10"
    │       └── → PackOpening Animation
    │               ├── Show pack animation
    │               ├── Reveal card with rarity effects
    │               └── Return to summon screen
    │
    ├── Click "Inventory" → Navigate to Inventory Screen
    │       ├── Use filters and sorting
    │       ├── Click card → Show Detail Panel
    │       └── Upgrade or Set Active
    │
    ├── Click "Shop" → Navigate to Shop Screen
    │       ├── Switch between Gems/Coins tabs
    │       └── Click purchase buttons
    │
    ├── Click "Battle" → Navigate to Battle Screen
    │       └── (Placeholder for future development)
    │
    └── Click "Quests" → (Not yet implemented)
```

## 📊 Module Dependencies

```
MainUIScript.lua
    ├── Requires: UIController
    │   └── Requires: UIAnimations
    │       └── Requires: DesignConstants
    │
    ├── Requires: MainMenuFrame
    │   ├── Requires: UIBuilder
    │   │   └── Requires: DesignConstants
    │   └── Requires: UIAnimations
    │
    ├── Requires: SummonFrame
    │   ├── Requires: UIBuilder
    │   └── Requires: UIAnimations
    │
    ├── Requires: PackOpeningFrame
    │   ├── Requires: UIBuilder
    │   └── Requires: UIAnimations
    │
    ├── Requires: InventoryFrame
    │   ├── Requires: UIBuilder
    │   └── Requires: UIAnimations
    │
    ├── Requires: ShopFrame
    │   ├── Requires: UIBuilder
    │   └── Requires: UIAnimations
    │
    └── Requires: BattleFrame
        ├── Requires: UIBuilder
        └── Requires: UIAnimations
```

## 🎨 UI Layer Organization (Z-Index)

```
Layer 8: TopMost (Critical popups)
Layer 7: Popup (Detail panels, confirmations)
Layer 6: Animation (Pack opening overlay)
Layer 5: Overlay (Modal backgrounds)
Layer 4: Panel (Active UI screens)
Layer 3: Card (Card elements)
Layer 2: Content (General content)
Layer 1: Background (Base layer)
```

## 📱 Responsive Design

The UI adapts to different screen sizes:
- Uses UDim2 scale values for responsive sizing
- Text scales appropriately
- Buttons maintain touch-friendly sizes
- Layouts automatically adjust
- Scrolling enabled for overflowing content

## 🔧 Customization Points

Key areas for easy customization:

1. **DesignConstants.lua** - All colors, sizes, timing
2. **Banner Configuration** - SummonFrame.lua
3. **Shop Packages** - ShopFrame.lua
4. **Card Stats** - InventoryFrame.lua
5. **Gacha Rates** - MainUIScript.lua
6. **Animation Speeds** - UIAnimations.lua

## 📈 Performance Considerations

- Animations use TweenService (hardware accelerated)
- Lazy loading for inventory cards (recommended for 100+ cards)
- Efficient cleanup of temporary effects
- ZIndex optimization reduces overdraw
- Event connections properly managed

---

**Total Files:** 13 Lua scripts + 3 documentation files
**Total Lines of Code:** ~3000+ lines
**Estimated Setup Time:** 15-30 minutes

