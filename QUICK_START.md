# K-Pop Gacha Game - Quick Start Guide

## ⚡ 3-Minute Setup

### 1️⃣ Create RemoteFunctions (ReplicatedStorage)
- Right-click **ReplicatedStorage** → Insert Object → **RemoteFunction**
- Create 3 RemoteFunctions with these exact names:
  - `SummonCard`
  - `GetRotationState`
  - `GetPlayerData`

### 2️⃣ Add ModuleScript (ReplicatedStorage)
- Create **ModuleScript** in ReplicatedStorage
- Name it: `CardDatabase`
- Copy code from: `src/ReplicatedStorage/CardDatabase.lua`

### 3️⃣ Add ServerScript (ServerScriptService)
- Create **Script** in ServerScriptService
- Name it: `GameServer`
- Copy code from: `src/ServerScriptService/GameServer.lua`

### 4️⃣ Add LocalScript (StarterGui)
- Create **LocalScript** in StarterGui
- Name it: `GameClient`
- Copy code from: `src/StarterGui/GameClient.lua`

### 5️⃣ Enable DataStore (Optional for Testing)
- **Game Settings** → Security → Enable **Studio Access to API Services**

### ✅ Done! Press Play

---

## 🎮 Game Controls

### Summon Screen
- **Main Banner**: Rotates every 15 minutes (Gen 2 → Gen 3 → Gen 4 → Gen 5)
- **Pull x1**: Cost 100 crystals
- **Pull x10**: Cost 900 crystals (not implemented yet)
- **Pity System**: Guaranteed Legendary/Mythic at 70 pulls

### Navigation
- **Battle**: (Coming soon)
- **Summon**: Open gacha screen
- **Inventory**: View collected cards
- **Shop**: (Coming soon)

---

## 📊 Key Features

✅ **Banner Rotation**: Auto-rotates every 15 minutes  
✅ **Pity System**: Guaranteed high-rarity at 70 pulls  
✅ **Pack Animation**: Shake → Flash → Card Reveal  
✅ **Pokemon-Style Cards**: Stats, rarity, generation badges  
✅ **DataStore**: Persistent player progress  
✅ **Mobile-Friendly**: Responsive UI design  

---

## 🎨 Card Rarities

| Rarity | Color | Drop Rate |
|--------|-------|-----------|
| Common | Gray | 50% |
| Rare | Blue | 30% |
| Epic | Purple | 15% |
| Legendary | Gold | 4% |
| Mythic | Rainbow | 1% |

---

## 🔄 Banner Schedule

The banner automatically rotates every **15 minutes**:

1. **Gen 2** (2nd Gen K-Pop: 2005-2011)
   - Taeyeon, IU, Hyuna, Dara, Bom

2. **Gen 3** (3rd Gen K-Pop: 2012-2017)
   - Jennie, Nayeon, Irene, Chungha, Soyeon, Minnie

3. **Gen 4** (4th Gen K-Pop: 2018-2022)
   - Wonyoung, Karina, Yeji, Sullyoon

4. **Gen 5** (5th Gen K-Pop: 2023-Present)
   - Minji, Hanni, Jiwoo, Wonhee, Yunah

---

## 🧪 Testing Tips

### Test Banner Rotation Faster
In `GameServer.lua`, change line:
```lua
local BANNER_ROTATION_INTERVAL = 900  -- Change to 60 for 1-minute testing
```

### Test Pity System Faster
In `GameServer.lua`, change line:
```lua
local MAX_PITY = 70  -- Change to 5 for quick testing
```

### Get More Currency
In `GameServer.lua`, change line:
```lua
local STARTING_CURRENCY = 1000  -- Change to 10000 for testing
```

---

## 🐛 Common Issues

### "RemoteFunction not found"
➜ Create all 3 RemoteFunctions in ReplicatedStorage

### No UI appears
➜ Make sure GameClient is in StarterGui

### DataStore not saving
➜ Enable API Services in Game Settings → Security

### Cards show placeholder images
➜ Upload images to Roblox and update asset IDs in CardDatabase

---

## 📱 Mobile Testing

1. Click **Emulation** tab in Studio
2. Select device (iPhone, iPad, etc.)
3. Test touch controls

---

## 🎯 Next Steps

1. ✅ Test single pull
2. ✅ Check pack opening animation
3. ✅ View cards in inventory
4. ✅ Wait for banner rotation (or reduce timer)
5. ✅ Test pity system

---

## 📚 Full Documentation

For detailed setup, customization, and troubleshooting:
➜ See **SETUP_INSTRUCTIONS.md**

---

**Happy Gaming! ✨**
