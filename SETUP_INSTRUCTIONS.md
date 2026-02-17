# K-Pop Idol Gacha Game - Setup Instructions

## 📋 Overview
This is a complete modular gacha game framework for Roblox with:
- Time-based banner rotation (15-minute cycles)
- Pity system (70 pulls guaranteed legendary/mythic)
- Pokemon-style card UI
- Inventory system
- DataStore persistence

---

## 🗂️ File Structure

### 1. **CardDatabase.lua** → ReplicatedStorage
- Contains all idol data (16 idols across Gen 2-5)
- Handles rarity weights and random selection
- Provides filtering functions

### 2. **GameServer.lua** → ServerScriptService
- Manages banner rotation logic
- Implements pity system
- Handles DataStore saving/loading
- Creates RemoteFunctions for client-server communication

### 3. **GameClient.lua** → StarterGui > ScreenGui
- Handles all UI interactions
- Pack opening animations
- Inventory display
- Updates rotation timer

---

## 🛠️ Installation Steps

### Step 1: Create the Module Script
1. Open **Roblox Studio**
2. Go to **ReplicatedStorage**
3. Insert a **ModuleScript** (right-click → Insert Object)
4. Rename it to **"CardDatabase"**
5. Delete the default code
6. Copy and paste the entire contents of **CardDatabase.lua**

### Step 2: Create the Server Script
1. Go to **ServerScriptService**
2. Insert a **Script** (NOT LocalScript)
3. Rename it to **"GameServer"**
4. Delete the default code
5. Copy and paste the entire contents of **GameServer.lua**

### Step 3: Create the ScreenGui and UI Elements Manually
1. Go to **StarterGui**
2. Insert a **ScreenGui**
3. Rename it to **"GachaGameUI"** (or any name)
4. **Manually create all UI elements** following **MANUAL_UI_GUIDE.md**
5. Position buttons on the **left side**
6. Position currency labels on the **bottom left**
7. Design colors and sizes to your preference

### Step 4: Create the Client Script
1. Inside the **ScreenGui** you created
2. Insert a **LocalScript**
3. Rename it to **"GameClient"**
4. Delete the default code
5. Copy and paste the entire contents of **GameClient.lua**

**Note:** The script will automatically connect to your manually-created UI elements by name.

---

## 🎨 ScreenGui Structure (Manual Creation)

Create this exact hierarchy in **StarterGui > GachaGameUI**:

```
GachaGameUI (ScreenGui)
│
├── GameClient (LocalScript) ← Your client script goes here
│
├── CurrencyFrame (Frame)
│   ├── UICorner
│   ├── CurrencyLabel (TextLabel) → Text: "💰 1000"
│   └── GemsLabel (TextLabel) → Text: "💎 500"
│
├── LeftButtons (Frame)
│   ├── UIListLayout (Vertical, 10px padding)
│   ├── UICorner
│   ├── SummonButton (TextButton) → Text: "Main Banner"
│   ├── LimitedSummonButton (TextButton) → Text: "Limited Banner"
│   └── InventoryButton (TextButton) → Text: "Inventory"
│
├── BannerInfo (Frame)
│   ├── UICorner
│   ├── CurrentEraLabel (TextLabel) → Text: "Current Era: Gen 2"
│   ├── TimerLabel (TextLabel) → Text: "⏱️ 14:59"
│   └── PityLabel (TextLabel) → Text: "Pity: 0/70"
│
└── InventoryFrame (Frame) → Visible: false
    ├── UICorner
    ├── CloseButton (TextButton) → Text: "X"
    ├── Title (TextLabel) → Text: "My Collection"
    └── ScrollFrame (ScrollingFrame)
        ├── UIGridLayout (4 columns, 2% padding)
        └── (Cards will be generated here)
```

---

## 📐 Detailed UI Positioning Guide

### CurrencyFrame (Bottom Left)
```
Size: UDim2.fromScale(0.25, 0.08)
Position: UDim2.fromScale(0.02, 0.9)
BackgroundColor3: RGB(30, 35, 45)
```

**CurrencyLabel:**
```
Size: UDim2.fromScale(0.48, 0.8)
Position: UDim2.fromScale(0.02, 0.1)
TextScaled: true
Font: GothamBold
TextColor3: RGB(255, 200, 50)
```

**GemsLabel:**
```
Size: UDim2.fromScale(0.48, 0.8)
Position: UDim2.fromScale(0.5, 0.1)
TextScaled: true
Font: GothamBold
TextColor3: RGB(100, 200, 255)
```

### LeftButtons (Left Side)
```
Size: UDim2.fromScale(0.15, 0.4)
Position: UDim2.fromScale(0.02, 0.3)
BackgroundColor3: RGB(20, 22, 28)
BackgroundTransparency: 0.3
```

**UIListLayout Settings:**
- Vertical
- Padding: UDim.new(0, 10)
- HorizontalAlignment: Center

**SummonButton:**
```
Size: UDim2.fromScale(0.9, 0.28)
BackgroundColor3: RGB(100, 80, 255)
TextColor3: RGB(240, 240, 240)
Font: GothamBold
TextScaled: true
```

**LimitedSummonButton:**
```
Size: UDim2.fromScale(0.9, 0.28)
BackgroundColor3: RGB(255, 100, 180)
TextColor3: RGB(240, 240, 240)
Font: GothamBold
TextScaled: true
```

**InventoryButton:**
```
Size: UDim2.fromScale(0.9, 0.28)
BackgroundColor3: RGB(50, 200, 255)
TextColor3: RGB(240, 240, 240)
Font: GothamBold
TextScaled: true
```

### BannerInfo (Top Center)
```
Size: UDim2.fromScale(0.4, 0.15)
Position: UDim2.fromScale(0.5, 0.1)
AnchorPoint: Vector2.new(0.5, 0.5)
BackgroundColor3: RGB(30, 35, 45)
```

**CurrentEraLabel:**
```
Size: UDim2.fromScale(0.9, 0.3)
Position: UDim2.fromScale(0.5, 0.25)
AnchorPoint: Vector2.new(0.5, 0.5)
TextScaled: true
Font: GothamBold
TextColor3: RGB(255, 200, 100)
```

**TimerLabel:**
```
Size: UDim2.fromScale(0.9, 0.25)
Position: UDim2.fromScale(0.5, 0.6)
AnchorPoint: Vector2.new(0.5, 0.5)
TextScaled: true
Font: Gotham
TextColor3: RGB(200, 200, 200)
```

**PityLabel:**
```
Size: UDim2.fromScale(0.9, 0.25)
Position: UDim2.fromScale(0.5, 0.85)
AnchorPoint: Vector2.new(0.5, 0.5)
TextScaled: true
Font: Gotham
TextColor3: RGB(240, 240, 240)
```

### InventoryFrame (Full Screen Overlay)
```
Size: UDim2.fromScale(0.9, 0.85)
Position: UDim2.fromScale(0.5, 0.5)
AnchorPoint: Vector2.new(0.5, 0.5)
BackgroundColor3: RGB(25, 28, 35)
Visible: false
ZIndex: 50
```

**ScrollFrame:**
```
Size: UDim2.fromScale(0.95, 0.8)
Position: UDim2.fromScale(0.5, 0.55)
AnchorPoint: Vector2.new(0.5, 0.5)
BackgroundColor3: RGB(20, 22, 28)
ScrollBarThickness: 8
```

**UIGridLayout (inside ScrollFrame):**
- CellSize: UDim2.fromScale(0.22, 0.35)
- CellPadding: UDim2.fromScale(0.02, 0.02)

---

## 🔑 Important Notes

### DataStore Setup
- The game uses **DataStoreService**
- DataStore name: `"PlayerData_V1"`
- Make sure **API Services** are enabled in Game Settings

### Banner Rotation Math
The server uses this formula to rotate banners:
```lua
local cycleNumber = math.floor(os.time() / 900) % 4
```
- Every **900 seconds (15 minutes)**, the generation changes
- Order: Gen 2 → Gen 3 → Gen 4 → Gen 5 → Repeat

### Pity System Logic
- Increments by 1 per summon
- At **70 pulls**, forces Legendary or Mythic
- Resets to 0 when Legendary/Mythic obtained

### Currency Costs
- Each summon costs **100 Currency**
- Players start with **1000 Currency** and **500 Gems**

---

## 🎮 Testing the Game

### 1. Test Rotation System
- Run the game
- Check the "Current Era" label
- Wait for the timer to count down
- Verify generation changes after 15 minutes

### 2. Test Summons
- Click "Main Banner" button
- Watch the pack opening animation
- Verify card appears with correct rarity colors
- Check currency deducted

### 3. Test Pity System
To test pity quickly, modify the cost in GameServer.lua temporarily:
```lua
local cost = 10 -- Changed from 100 for testing
```

### 4. Test Inventory
- Perform multiple summons
- Click "Inventory" button
- Verify all pulled cards appear
- Test filters (if implemented)

---

## 🎨 Customization

### Change Banner Rotation Time
In **GameServer.lua**, line 33:
```lua
local ROTATION_INTERVAL = 900 -- Change to desired seconds
```

### Adjust Pity Count
In **GameServer.lua**, line 34:
```lua
local MAX_PITY = 70 -- Change to desired pity count
```

### Modify Rarity Rates
In **CardDatabase.lua**, lines 168-174:
```lua
CardDatabase.RarityWeights = {
    Common = 50.0,    -- 50%
    Rare = 30.0,      -- 30%
    Epic = 15.0,      -- 15%
    Legendary = 4.5,  -- 4.5%
    Mythic = 0.5      -- 0.5%
}
```

### Add More Idols
Add entries to the `CardDatabase.Idols` table following this structure:
```lua
{
    Id = 17,
    Name = "Your Idol Name",
    Group = "Group Name",
    Generation = "Gen 2", -- or Gen 3, 4, 5
    Rarity = "Legendary",
    Concept = "Girl Crush",
    Stats = {
        HP = 90,
        Vocal = 85,
        Dance = 88,
        Charisma = 92
    },
    Image = "rbxassetid://YOUR_IMAGE_ID",
    Description = "Description here"
}
```

### Replace Placeholder Images
1. Upload images to Roblox (Create > Decals)
2. Copy the Asset ID
3. Replace `"rbxassetid://0"` with `"rbxassetid://YOUR_ID"`

---

## 🐛 Troubleshooting

### "Data not loaded" error
- Wait 2-3 seconds after joining
- Check Output for server errors
- Verify DataStore is enabled

### Banner rotation not updating
- Check server time with `print(os.time())`
- Verify RemoteFunction connections
- Restart game to reset timer

### Cards not appearing in inventory
- Check DataStore save/load functions
- Verify `AddIdolToInventory` is called
- Check Output for errors

### Animation not playing
- Verify TweenService is working
- Check ZIndex values (overlay should be 100+)
- Look for script errors in Output

---

## 📚 Additional Features to Implement

Want to expand the game? Here are ideas:
- **Battle System**: Use idol stats for PvE/PvP
- **Dusting**: Convert duplicate cards to currency
- **Achievements**: Track milestones
- **Trading**: Player-to-player card trades
- **Leveling**: Enhance idol stats
- **Teams**: Assemble squads for battles
- **Events**: Limited-time banners with exclusive idols

---

## 📞 Support

If you encounter issues:
1. Check the **Output** window for errors
2. Verify all scripts are in correct locations
3. Ensure UI elements have correct names
4. Test in **Play Solo** mode first

---

## ✅ Final Checklist

Before publishing:
- [ ] CardDatabase in ReplicatedStorage
- [ ] GameServer in ServerScriptService
- [ ] ScreenGui created in StarterGui
- [ ] All UI elements created with correct names
- [ ] GameClient inside ScreenGui
- [ ] UICorners added to all frames/buttons
- [ ] DataStore enabled in Game Settings
- [ ] Tested summon functionality
- [ ] Tested inventory display
- [ ] Tested banner rotation
- [ ] Replaced placeholder images (optional)

---

**Enjoy your K-Pop Idol Gacha Game! 🎤✨**
