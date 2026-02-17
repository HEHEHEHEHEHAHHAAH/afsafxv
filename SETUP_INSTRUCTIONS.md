# K-Pop Idol Gacha Game - Setup Instructions

## 📋 Overview

This is a complete, modular Roblox game framework for a K-Pop Idol Gacha Game featuring:
- **Banner Rotation System**: Rotates every 15 minutes through Gen 2-5 K-Pop eras
- **Pity System**: Guarantees Legendary/Mythic cards at 70 pulls
- **Modern UI**: Mobile-friendly interface with animations
- **Card Collection**: Pokemon-style card display with stats
- **DataStore Integration**: Persistent player progress

---

## 🗂️ File Structure

```
ReplicatedStorage/
├── CardDatabase (ModuleScript)
├── SummonCard (RemoteFunction)
├── GetRotationState (RemoteFunction)
└── GetPlayerData (RemoteFunction)

ServerScriptService/
└── GameServer (Script)

StarterGui/ (or StarterPlayer.StarterPlayerScripts)
└── GameClient (LocalScript)
```

---

## 🔧 Setup Steps

### Step 1: Create RemoteFunctions in ReplicatedStorage

1. Open Roblox Studio
2. In the Explorer, navigate to **ReplicatedStorage**
3. Create **three RemoteFunctions** (right-click → Insert Object → RemoteFunction):
   - Name: `SummonCard`
   - Name: `GetRotationState`
   - Name: `GetPlayerData`

### Step 2: Add the ModuleScript (CardDatabase)

1. In **ReplicatedStorage**, create a new **ModuleScript**
2. Name it: `CardDatabase`
3. Copy the contents of `src/ReplicatedStorage/CardDatabase.lua` into this script
4. This module contains all idol data organized by generation (Gen 2-5)

### Step 3: Add the ServerScript (GameServer)

1. Navigate to **ServerScriptService**
2. Create a new **Script** (NOT LocalScript)
3. Name it: `GameServer`
4. Copy the contents of `src/ServerScriptService/GameServer.lua` into this script
5. This handles all server-side logic including:
   - Banner rotation (every 15 minutes)
   - Pity system (max 70 pulls)
   - DataStore for player progress
   - Gacha pull calculations

### Step 4: Add the LocalScript (GameClient)

1. Navigate to **StarterGui** (or **StarterPlayer → StarterPlayerScripts** for better organization)
2. Create a new **LocalScript**
3. Name it: `GameClient`
4. Copy the contents of `src/StarterGui/GameClient.lua` into this script
5. This creates the entire UI including:
   - Main menu with navigation
   - Summon screen with banner rotation display
   - Pack opening animations
   - Card display (Pokemon card style)
   - Inventory system

### Step 5: Configure DataStore (Optional but Recommended)

1. Go to **Game Settings** (Home → Game Settings)
2. Navigate to **Security** tab
3. Enable **Studio Access to API Services**
4. This allows DataStore to work in Studio for testing

---

## 🎮 How It Works

### Banner Rotation System

The game automatically rotates banners every **15 minutes** using this formula:

```lua
local currentIndex = math.floor(os.time() / 900) % 4
```

This creates a cycle through:
- **Gen 2** (2nd Gen K-Pop: 2005-2011)
- **Gen 3** (3rd Gen K-Pop: 2012-2017)
- **Gen 4** (4th Gen K-Pop: 2018-2022)
- **Gen 5** (5th Gen K-Pop: 2023-Present)

The UI displays:
- Current generation banner
- Countdown timer to next rotation
- Featured idols from the current generation

### Pity System

- Each failed pull increments the **PityCounter**
- At **70 pulls**, the next pull is **guaranteed** to be Legendary or Mythic
- Pity counter resets when you pull Legendary/Mythic
- UI shows pity progress and glows when > 60

### Gacha Pull Logic

Rarity weights (can be adjusted in CardDatabase.lua):
- **Common**: 50%
- **Rare**: 30%
- **Epic**: 15%
- **Legendary**: 4%
- **Mythic**: 1%

Pull costs:
- **Single Pull**: 100 Crystals
- **10-Pull**: 900 Crystals (10% discount)

### Card Display System

Cards are styled like Pokemon cards with:
- **Name** and **Element** icon (top)
- **Large character image** (center)
- **Stats display** with icons (HP, Vocal, Dance, Charisma)
- **Concept type** (Girl Crush, Cute, Elegant, etc.)
- **Rarity badge** with color-coded border
- **Generation badge** (Gen 2-5)
- **Holographic effect** for Mythic cards

---

## 🎨 Customization Guide

### Adding New Idols

Edit `CardDatabase.lua` and add new entries to the `Idols` table:

```lua
{
    Id = 21,
    Name = "NewIdol",
    Group = "GroupName",
    Generation = "Gen 4",
    Rarity = "Epic",
    Concept = "Girl Crush",
    Stats = {
        HP = 85,
        Vocal = 90,
        Dance = 88,
        Charisma = 92
    },
    Image = "rbxassetid://YOUR_IMAGE_ID",
    Description = "Description here",
    Element = "Fire",
    SpecialAbility = "Ability description"
}
```

### Changing Rarity Weights

Edit the `RarityWeights` table in `CardDatabase.lua`:

```lua
CardDatabase.RarityWeights = {
    Common = 40,    -- Reduced from 50%
    Rare = 30,
    Epic = 20,      -- Increased from 15%
    Legendary = 8,  -- Doubled
    Mythic = 2      -- Doubled
}
```

### Adjusting Banner Rotation Time

Edit `BANNER_ROTATION_INTERVAL` in `GameServer.lua`:

```lua
local BANNER_ROTATION_INTERVAL = 900  -- 15 minutes (in seconds)
-- Change to:
local BANNER_ROTATION_INTERVAL = 1800 -- 30 minutes
-- Or:
local BANNER_ROTATION_INTERVAL = 300  -- 5 minutes (for testing)
```

### Modifying Pity System

Edit `MAX_PITY` in `GameServer.lua`:

```lua
local MAX_PITY = 70
-- Change to:
local MAX_PITY = 90  -- Harder pity
-- Or:
local MAX_PITY = 50  -- Easier pity
```

### Changing Pull Costs

Edit cost constants in `GameServer.lua`:

```lua
local PULL_COST_SINGLE = 100
local PULL_COST_TEN = 900
```

### UI Color Customization

Edit the `COLORS` table in `GameClient.lua`:

```lua
local COLORS = {
    Background = Color3.fromRGB(20, 22, 28),
    Primary = Color3.fromRGB(138, 80, 255),  -- Purple
    Secondary = Color3.fromRGB(255, 100, 150), -- Pink
    -- etc...
}
```

---

## 🖼️ Adding Idol Images

To add actual images to cards:

1. Upload images to Roblox (Create → Decals → Upload Image)
2. Copy the **Asset ID** (the number from the URL)
3. Update the idol's `Image` field in `CardDatabase.lua`:

```lua
Image = "rbxassetid://YOUR_ASSET_ID_HERE"
```

Example:
```lua
Image = "rbxassetid://123456789"
```

---

## 🧪 Testing Guide

### Testing Banner Rotation

For faster testing, temporarily change the rotation interval:

```lua
-- In GameServer.lua
local BANNER_ROTATION_INTERVAL = 60  -- Test with 1-minute rotations
```

Then observe the banner change every minute in the UI.

### Testing Pity System

Temporarily lower the pity threshold:

```lua
-- In GameServer.lua
local MAX_PITY = 5  -- Test pity after 5 pulls
```

Do 5 pulls and verify the 6th pull is Legendary/Mythic.

### Testing DataStore

1. Enable **Studio Access to API Services** (see Step 5)
2. Play the game in Studio
3. Make some pulls to earn cards
4. Stop the game
5. Play again - your progress should be saved

---

## 📱 Mobile Optimization

The UI is designed to be mobile-friendly:
- All UI elements use `UDim2.fromScale()` for responsive sizing
- Touch-friendly button sizes (minimum 0.12 scale)
- ScrollingFrame for inventory on small screens
- Text uses `TextScaled = true` for readability

To test on mobile:
1. Click **Emulation** tab in Studio
2. Select a mobile device (e.g., iPhone, iPad)
3. Adjust UI if needed

---

## 🐛 Troubleshooting

### "RemoteFunction not found" Warning

**Problem**: Console shows warnings about missing RemoteFunctions

**Solution**: Make sure you created all three RemoteFunctions in ReplicatedStorage:
- SummonCard
- GetRotationState
- GetPlayerData

### DataStore Not Saving

**Problem**: Player progress doesn't persist between sessions

**Solution**: 
1. Enable "Studio Access to API Services" in Game Settings
2. Make sure the game is Published (not just saved locally)
3. Check Output for DataStore error messages

### UI Not Showing

**Problem**: No UI appears when testing

**Solution**:
1. Check that GameClient is in StarterGui (or StarterPlayerScripts)
2. Check Output console for errors
3. Make sure CardDatabase module exists in ReplicatedStorage

### Cards Showing Placeholder Images

**Problem**: Cards show "📸" instead of idol images

**Solution**: Upload images to Roblox and update the `Image` field in CardDatabase with the asset IDs

### Banner Not Rotating

**Problem**: Banner stays on one generation

**Solution**:
1. Check server console for errors
2. Verify BANNER_ROTATION_INTERVAL is set correctly
3. For testing, set it to a lower value (e.g., 60 seconds)

---

## 🚀 Advanced Features (Future Additions)

### Suggested Enhancements

1. **Battle System**
   - Use idol stats (HP, Vocal, Dance, Charisma) for turn-based battles
   - Special abilities from CardDatabase

2. **Daily Missions**
   - Login rewards
   - Pull X times mission
   - Collect specific generation mission

3. **Card Evolution/Upgrade**
   - Merge duplicate cards to level up
   - Increase stats with materials

4. **Trading System**
   - Player-to-player card trading
   - Trade offers and history

5. **Leaderboards**
   - Most cards collected
   - Rarest collection
   - Battle rankings

6. **Limited Events**
   - Seasonal banners (Valentine's, Halloween, etc.)
   - Collaboration events
   - Special limited cards

7. **Sound Effects & Music**
   - K-Pop background music
   - Pull sound effects
   - Rarity reveal sounds

8. **VIP/Premium System**
   - Increased pull rates
   - Daily currency bonus
   - Exclusive cards

---

## 📊 Card Database Statistics

Current database includes:
- **Total Idols**: 20
- **Gen 2**: 5 idols
- **Gen 3**: 6 idols
- **Gen 4**: 4 idols
- **Gen 5**: 5 idols

Rarity distribution:
- **Common**: 2 cards
- **Rare**: 4 cards
- **Epic**: 6 cards
- **Legendary**: 6 cards
- **Mythic**: 2 cards

---

## 💡 Tips for Game Balance

1. **Starting Currency**: Players start with 1,000 crystals (10 pulls)
2. **Pull Costs**: Balance currency earning vs. pull costs
3. **Pity System**: 70 pulls is fair but can be adjusted
4. **Rarity Rates**: Current rates favor Commons; adjust for more excitement
5. **Banner Rotation**: 15 minutes is good for engagement; adjust based on testing

---

## 📞 Support

If you encounter issues not covered in this guide:

1. Check the **Output** console in Studio for error messages
2. Verify all files are in the correct locations
3. Ensure RemoteFunctions are properly named and located
4. Test with a fresh Studio session

---

## 🎉 You're Ready!

Your K-Pop Idol Gacha Game is now set up! Press **Play** in Studio to test it.

**First Steps After Setup:**
1. Test a single pull on the Main Banner
2. Watch the pack opening animation
3. Check your inventory to see collected cards
4. Wait for banner rotation or change the interval for testing
5. Test the pity system by doing multiple pulls

Enjoy building your K-Pop idol collection! ✨

---

**Created by**: Senior Roblox Game Developer
**Framework Version**: 1.0
**Last Updated**: February 2026
