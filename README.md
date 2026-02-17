# 🎤 K-Pop Idol Gacha Game Framework

A complete, modular Roblox game framework for a K-Pop themed gacha/collection game featuring banner rotation, pity system, and Pokemon-style card displays.

![Game Preview](image.png)

## ✨ Features

### 🎰 Gacha System
- **Weighted Random Pulls**: Common (50%), Rare (30%), Epic (15%), Legendary (4%), Mythic (1%)
- **Pity System**: Guaranteed Legendary/Mythic at 70 pulls
- **Currency Management**: Crystal-based economy with DataStore persistence

### 🔄 Banner Rotation
- **Automatic Rotation**: Changes every 15 minutes
- **Generation Cycle**: Gen 2 → Gen 3 → Gen 4 → Gen 5 → Repeat
- **Live Countdown**: Real-time timer showing next rotation
- **Math-Based System**: Uses `math.floor(os.time() / 900) % 4` for consistency

### 🃏 Card Collection
- **20+ K-Pop Idols**: Organized by generation (2nd-5th Gen)
- **Pokemon-Style Cards**: Stats display, rarity badges, holographic effects
- **Detailed Stats**: HP, Vocal, Dance, Charisma for each idol
- **Rarity System**: 5 tiers with unique colors and effects

### 🎨 Modern UI
- **Mobile-Friendly**: Responsive design using UDim2.fromScale
- **Smooth Animations**: Pack opening with shake, flash, and flip effects
- **Visual Feedback**: Glowing effects, tweens, particles for high-rarity pulls
- **Navigation System**: Battle, Summon, Inventory, Shop screens

### 💾 Data Persistence
- **DataStore Integration**: Saves currency, pity counter, and card collection
- **Auto-Save**: Periodic saves every 5 minutes
- **Session Management**: Loads on join, saves on leave

## 🚀 Quick Start

### Prerequisites
- Roblox Studio
- Basic understanding of Roblox scripting (optional)

### Installation (3 Minutes)

1. **Create RemoteFunctions** in ReplicatedStorage:
   - `SummonCard`
   - `GetRotationState`
   - `GetPlayerData`

2. **Add Scripts**:
   - `CardDatabase` (ModuleScript) → ReplicatedStorage
   - `GameServer` (Script) → ServerScriptService
   - `GameClient` (LocalScript) → StarterGui

3. **Enable DataStore** (optional):
   - Game Settings → Security → Enable "Studio Access to API Services"

4. **Press Play!** 🎮

📖 **Detailed Setup**: See [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)  
⚡ **Quick Reference**: See [QUICK_START.md](QUICK_START.md)

## 📁 Project Structure

```
src/
├── ReplicatedStorage/
│   └── CardDatabase.lua      # Idol data, stats, and helper functions
├── ServerScriptService/
│   └── GameServer.lua         # Banner rotation, pity logic, DataStore
└── StarterGui/
    └── GameClient.lua         # UI generation, animations, user input

docs/
├── SETUP_INSTRUCTIONS.md      # Complete setup and customization guide
└── QUICK_START.md             # 3-minute quick start guide
```

## 🎮 How to Play

1. **Open Summon Screen**: Click "Summon" in bottom navigation
2. **Check Current Banner**: See which generation is active
3. **Pull Cards**: Click "Pull x1" (costs 100 crystals)
4. **Watch Animation**: Enjoy the pack opening sequence
5. **Collect Cards**: Build your idol collection
6. **View Inventory**: See all collected cards with stats

## 🎨 Card System

### Rarities & Drop Rates

| Rarity | Color | Rate | Pity Reset |
|--------|-------|------|------------|
| 🔘 Common | Gray | 50% | ❌ |
| 🔵 Rare | Blue | 30% | ❌ |
| 🟣 Epic | Purple | 15% | ❌ |
| 🟡 Legendary | Gold | 4% | ✅ |
| 🌈 Mythic | Rainbow | 1% | ✅ |

### Generations & Idols

**Gen 2** (2005-2011): Taeyeon, IU, Hyuna, Dara, Bom  
**Gen 3** (2012-2017): Jennie, Nayeon, Irene, Chungha, Soyeon, Minnie  
**Gen 4** (2018-2022): Wonyoung, Karina, Yeji, Sullyoon  
**Gen 5** (2023-Present): Minji, Hanni, Jiwoo, Wonhee, Yunah

### Card Stats

Each idol has unique stats:
- **HP**: Health points for battle system
- **Vocal**: Singing ability
- **Dance**: Dancing skill
- **Charisma**: Stage presence and appeal

## 🔧 Customization

### Add New Idols

Edit `CardDatabase.lua`:

```lua
{
    Id = 21,
    Name = "YourIdol",
    Group = "GroupName",
    Generation = "Gen 4",
    Rarity = "Epic",
    Concept = "Girl Crush",
    Stats = {HP = 85, Vocal = 90, Dance = 88, Charisma = 92},
    Image = "rbxassetid://YOUR_ASSET_ID",
    Description = "Description here",
    Element = "Fire",
    SpecialAbility = "Ability description"
}
```

### Adjust Rates

Change rarity weights in `CardDatabase.lua`:

```lua
CardDatabase.RarityWeights = {
    Common = 40,
    Rare = 30,
    Epic = 20,
    Legendary = 8,
    Mythic = 2
}
```

### Modify Rotation Time

Edit `GameServer.lua`:

```lua
local BANNER_ROTATION_INTERVAL = 900  -- 15 minutes (in seconds)
```

### Change Pity Threshold

Edit `GameServer.lua`:

```lua
local MAX_PITY = 70  -- Pulls until guaranteed high-rarity
```

## 🧪 Testing

### Fast Banner Rotation (1 minute)
```lua
local BANNER_ROTATION_INTERVAL = 60
```

### Fast Pity Testing (5 pulls)
```lua
local MAX_PITY = 5
```

### More Starting Currency
```lua
local STARTING_CURRENCY = 10000
```

## 📱 Mobile Support

The UI is fully responsive and touch-friendly:
- All elements use relative scaling
- Large, tappable buttons
- Scrollable inventory
- Optimized for phones and tablets

Test on mobile:
1. Emulation tab → Select device
2. Test touch controls
3. Verify UI scaling

## 🎯 Roadmap

Planned features for future updates:

- [ ] **Battle System**: Turn-based combat using idol stats
- [ ] **10-Pull System**: Pull 10 cards at once with guaranteed rare
- [ ] **Limited Banners**: Seasonal/event-exclusive cards
- [ ] **Trading System**: Player-to-player card trading
- [ ] **Card Evolution**: Level up and enhance cards
- [ ] **Daily Missions**: Login rewards and challenges
- [ ] **Leaderboards**: Compete for best collection
- [ ] **Sound Effects**: K-Pop music and SFX
- [ ] **VIP System**: Premium features and bonuses

## 🐛 Troubleshooting

| Issue | Solution |
|-------|----------|
| "RemoteFunction not found" | Create all 3 RemoteFunctions in ReplicatedStorage |
| No UI appears | Check GameClient is in StarterGui |
| DataStore not saving | Enable API Services in Game Settings |
| Cards show placeholders | Upload images and update asset IDs |
| Banner not rotating | Check BANNER_ROTATION_INTERVAL value |

## 📊 Technical Details

### Banner Rotation Algorithm

```lua
-- Deterministic rotation based on Unix timestamp
local currentIndex = math.floor(os.time() / 900) % 4
local currentGen = GENERATION_CYCLE[currentIndex + 1]
```

This ensures:
- All servers show the same banner at the same time
- No server-side state needed
- Automatic rotation without external timers
- Predictable and testable

### Pity System Implementation

```lua
-- Track pulls per player
playerData.PityCounter = playerData.PityCounter + 1

-- Force high-rarity at threshold
if playerData.PityCounter >= MAX_PITY then
    rarity = math.random() > 0.5 and "Legendary" or "Mythic"
    playerData.PityCounter = 0
end
```

### UI Animation Sequence

1. **Pack appears** (fade in)
2. **Shake animation** (rotation tween, 6 cycles)
3. **White flash** (full-screen overlay)
4. **Card reveal** (scale up with elastic easing)
5. **Rarity effects** (particles, glow, holographic)

## 🤝 Contributing

This is a framework for learning and customization. Feel free to:
- Add new idols and generations
- Create custom card designs
- Implement battle mechanics
- Add sound effects and music
- Build on top of the framework

## 📄 License

This project is provided as-is for educational and personal use. K-Pop idol names and groups are used for demonstration purposes.

## 🙏 Credits

- **Framework Design**: Senior Roblox Game Developer
- **Card Style Inspiration**: Pokemon Trading Card Game
- **K-Pop Generations**: Based on actual K-Pop industry eras
- **UI Design**: Modern mobile-first principles

## 📞 Support

For questions or issues:
1. Check [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) for detailed docs
2. Review [QUICK_START.md](QUICK_START.md) for common issues
3. Check Output console for error messages

---

**Made with ❤️ for K-Pop and Roblox fans**

✨ **Start building your idol collection today!** ✨