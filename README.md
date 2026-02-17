# K-Pop Idol Card Battle - Roblox UI System

A complete, modern, mobile-friendly UI system for a K-Pop Idol Card Battle game built for Roblox.

## 🎮 What's Included

- ✨ **Main Menu** with animated navigation buttons
- 🎰 **Summon System** with 3 banner types, pity counter, and countdown timers
- 🎁 **Pack Opening Animations** with rarity-based visual effects
- 🎒 **Inventory System** with grid layout, filters, and card details
- 🛒 **Shop System** with gems and coins purchases
- 🎴 **Battle System** placeholder
- 🎨 **Complete Design System** with consistent colors, animations, and styling

## 📚 Documentation

- **[ROBLOX_UI_README.md](ROBLOX_UI_README.md)** - Complete documentation with features, customization, and usage
- **[INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)** - Step-by-step setup instructions for Roblox Studio
- **[PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)** - Visual hierarchy and data flow diagrams

## 🚀 Quick Start

1. Follow the [Installation Guide](INSTALLATION_GUIDE.md)
2. Copy all Lua scripts to your Roblox game
3. Run the game and enjoy the UI!

## 🎨 Features Highlights

### Summon/Banner System
- 3 banner tabs (Main, Event, Standard)
- Featured idol card display
- Countdown timers
- Pity system with visual progress
- Animated pull buttons

### Pack Opening Animation
- Full animation sequence (darken → pack → shake → flash → reveal)
- Rarity-based glow effects:
  - Common → Gray
  - Rare → Blue
  - Epic → Purple
  - Legendary → Gold with particles
  - Mythic → Rainbow with sparkles

### Inventory
- 4-column grid layout
- Filter by rarity
- Sort by power, level, newest, or rarity
- Detailed card view with stats
- Upgrade and set active functionality

### Shop
- Gems and coins purchase tabs
- Multiple package tiers
- "Popular" and "Best Value" tags
- Special effects for premium packages

## 📂 File Structure

```
ReplicatedStorage/
├── Shared/
│   └── DesignConstants.lua
└── Modules/
    └── UI/
        ├── UIController.lua
        ├── UIAnimations.lua
        └── UIBuilder.lua

StarterGui/
└── MainUI/
    ├── MainUIScript.lua (LocalScript)
    ├── MainMenuFrame.lua
    ├── SummonFrame.lua
    ├── PackOpeningFrame.lua
    ├── InventoryFrame.lua
    ├── ShopFrame.lua
    └── BattleFrame.lua
```

## 🛠️ Technologies

- **Roblox Lua** - Game scripting
- **TweenService** - Smooth animations
- **UI Design Patterns** - Modular and maintainable code

## 📱 Mobile Friendly

All UI elements are optimized for mobile devices with touch-friendly sizes and responsive layouts.

## 🎯 Perfect For

- K-Pop themed games
- Card collection games
- Gacha/summoning mechanics
- Idle battler games
- Any game needing a modern UI system

---

**Version 1.0.0** | Built with ❤️ for K-Pop fans and Roblox developers