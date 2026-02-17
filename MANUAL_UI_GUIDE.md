# Manual UI Creation Guide - K-Pop Gacha Game

This guide shows you how to create the UI **manually** in Roblox Studio.
All positioning, colors, and sizes are up to you!

---

## 📋 Required UI Elements

You must create these elements with **exact names** for the script to work:

### 1. Main ScreenGui
- Location: **StarterGui**
- Type: **ScreenGui**
- Name: **GachaGameUI** (or any name you like)

---

## 🎨 Elements to Create (Inside Your ScreenGui)

### Buttons (TextButton)
| Element Name | Type | Purpose |
|--------------|------|---------|
| `SummonButton` | TextButton | Main banner summon |
| `LimitedSummonButton` | TextButton | Limited banner summon |
| `InventoryButton` | TextButton | Open inventory |

**Tip:** Position these on the **left side** of the screen as you requested.

---

### Labels (TextLabel)
| Element Name | Type | Default Text | Purpose |
|--------------|------|--------------|---------|
| `CurrencyLabel` | TextLabel | "💰 1000" | Shows player currency |
| `GemsLabel` | TextLabel | "💎 500" | Shows player gems |
| `PityLabel` | TextLabel | "Pity: 0/70" | Shows pity counter |
| `CurrentEraLabel` | TextLabel | "Current Era: Gen 2" | Shows active generation |
| `TimerLabel` | TextLabel | "⏱️ 14:59" | Countdown to next rotation |

**Tip:** Position `CurrencyLabel` and `GemsLabel` in the **bottom left** as you requested.

---

### Inventory Frame (Frame)
| Element Name | Type | Properties |
|--------------|------|------------|
| `InventoryFrame` | Frame | Visible = **false** |

**Inside InventoryFrame, create:**
- `CloseButton` (TextButton) - To close the inventory
- `ScrollFrame` (ScrollingFrame) - To hold the cards

**Inside ScrollFrame, add:**
- `UIGridLayout` - Set CellSize and CellPadding to your preference

---

## 🛠️ Step-by-Step Creation

### Step 1: Create the ScreenGui
1. Open Roblox Studio
2. Go to **StarterGui**
3. Click the **+** button
4. Insert a **ScreenGui**
5. Rename it (e.g., "GachaGameUI")

---

### Step 2: Create Buttons (Left Side)

**Create SummonButton:**
1. Right-click your ScreenGui
2. Insert **TextButton**
3. Rename to **"SummonButton"**
4. Set properties:
   - Text: "Main Banner" or "Summon"
   - Position: YOUR CHOICE (e.g., left side)
   - Size: YOUR CHOICE
   - BackgroundColor3: YOUR CHOICE (suggest purple/blue)
   - TextScaled: **true**

**Repeat for:**
- **LimitedSummonButton** (suggest pink/red color)
- **InventoryButton** (suggest cyan/blue color)

**Pro Tip:** Use a **Frame** to group these buttons, then add **UIListLayout** for automatic spacing!

---

### Step 3: Create Currency Labels (Bottom Left)

**Create CurrencyLabel:**
1. Insert **TextLabel** into your ScreenGui
2. Rename to **"CurrencyLabel"**
3. Set properties:
   - Text: "💰 1000"
   - Position: **Bottom left** (your choice)
   - Size: YOUR CHOICE
   - TextColor3: Gold/Yellow
   - TextScaled: **true**

**Create GemsLabel:**
- Same as above, but:
  - Name: **"GemsLabel"**
  - Text: "💎 500"
  - TextColor3: Cyan/Blue

**Pro Tip:** Put both inside a **Frame** for easier positioning!

---

### Step 4: Create Banner Info Labels

**Create CurrentEraLabel:**
1. Insert **TextLabel**
2. Rename to **"CurrentEraLabel"**
3. Set properties:
   - Text: "Current Era: Gen 2"
   - Position: YOUR CHOICE (suggest top center)
   - TextScaled: **true**

**Create TimerLabel:**
- Name: **"TimerLabel"**
- Text: "⏱️ 14:59"

**Create PityLabel:**
- Name: **"PityLabel"**
- Text: "Pity: 0/70"

---

### Step 5: Create Inventory System

**Create InventoryFrame:**
1. Insert **Frame** into ScreenGui
2. Rename to **"InventoryFrame"**
3. Set properties:
   - Size: Large (cover most of screen)
   - Position: Center (use AnchorPoint 0.5, 0.5)
   - BackgroundColor3: Dark color
   - **Visible: false** ← IMPORTANT!
   - ZIndex: 10 (to appear above everything)

**Create CloseButton inside InventoryFrame:**
1. Insert **TextButton** into **InventoryFrame**
2. Rename to **"CloseButton"**
3. Set properties:
   - Text: "X" or "Close"
   - Position: Top right corner
   - BackgroundColor3: Red

**Create ScrollFrame inside InventoryFrame:**
1. Insert **ScrollingFrame** into **InventoryFrame**
2. Rename to **"ScrollFrame"**
3. Set properties:
   - Size: Fill most of InventoryFrame
   - CanvasSize: Will auto-adjust with content

**Create UIGridLayout inside ScrollFrame:**
1. Insert **UIGridLayout** into **ScrollFrame**
2. Set properties:
   - CellSize: YOUR CHOICE (e.g., `{0.22, 0}, {0, 300}`)
   - CellPadding: YOUR CHOICE (e.g., `{0.02, 0}, {0.02, 0}`)

---

### Step 6: Add the GameClient Script

1. Insert **LocalScript** into your ScreenGui
2. Rename to **"GameClient"**
3. Paste the code from **GameClient.lua**

---

## ✅ Checklist

Before running the game, verify you have:

- [ ] ScreenGui created in StarterGui
- [ ] SummonButton (TextButton)
- [ ] LimitedSummonButton (TextButton)
- [ ] InventoryButton (TextButton)
- [ ] CurrencyLabel (TextLabel)
- [ ] GemsLabel (TextLabel)
- [ ] PityLabel (TextLabel)
- [ ] CurrentEraLabel (TextLabel)
- [ ] TimerLabel (TextLabel)
- [ ] InventoryFrame (Frame, Visible = false)
- [ ] CloseButton inside InventoryFrame (TextButton)
- [ ] ScrollFrame inside InventoryFrame (ScrollingFrame)
- [ ] UIGridLayout inside ScrollFrame
- [ ] GameClient script inside ScreenGui (LocalScript)

---

## 🎨 Design Tips

### Colors I Recommend (But Your Choice!)

**Buttons:**
- Main Summon: Purple `RGB(100, 80, 255)`
- Limited Summon: Pink `RGB(255, 100, 180)`
- Inventory: Cyan `RGB(50, 200, 255)`

**Backgrounds:**
- Main Background: Dark `RGB(20, 22, 28)`
- Frames: Slightly lighter `RGB(30, 35, 45)`

**Text:**
- Currency: Gold `RGB(255, 200, 50)`
- Gems: Cyan `RGB(100, 200, 255)`
- Normal Text: White `RGB(240, 240, 240)`

### Layout Suggestions

**Left Side (Buttons):**
```
┌──────────────┐
│ Main Banner  │
├──────────────┤
│ Limited      │
├──────────────┤
│ Inventory    │
└──────────────┘
```

**Bottom Left (Currency):**
```
┌─────────────────┐
│ 💰 1000  💎 500 │
└─────────────────┘
```

**Top/Center (Banner Info):**
```
┌──────────────────────────┐
│ Current Era: Gen 3       │
│ ⏱️ 12:45 | Pity: 23/70   │
└──────────────────────────┘
```

---

## 🔧 Optional Enhancements

Want to make it prettier? Add these manually:

- **UICorner** to buttons/frames for rounded corners
- **UIStroke** for borders
- **UIGradient** for gradient backgrounds
- **UIListLayout** to auto-arrange buttons
- **UIPadding** for spacing inside frames

---

## 🐛 Troubleshooting

### "CurrencyLabel is not a valid member of ScreenGui"
- **Fix:** Make sure you named the TextLabel exactly **"CurrencyLabel"** (case-sensitive!)

### "Infinite yield possible on WaitForChild"
- **Fix:** You're missing one of the required elements. Check the checklist above.

### Buttons don't respond
- **Fix:** Make sure they're **TextButtons**, not TextLabels or ImageButtons.

### Inventory doesn't show cards
- **Fix:** Make sure you have ScrollFrame with UIGridLayout inside InventoryFrame.

---

## 🎯 Minimal Setup

If you want to test quickly with minimal UI:

1. Create the 3 buttons (SummonButton, LimitedSummonButton, InventoryButton)
2. Create the 5 labels (CurrencyLabel, GemsLabel, PityLabel, CurrentEraLabel, TimerLabel)
3. Create InventoryFrame with CloseButton and ScrollFrame
4. Add UIGridLayout to ScrollFrame
5. Done! Position/color them however you like.

---

## 🚀 You're Ready!

Once you've created all elements:
1. Add **CardDatabase.lua** to ReplicatedStorage (ModuleScript)
2. Add **GameServer.lua** to ServerScriptService (Script)
3. Add **GameClient.lua** to your ScreenGui (LocalScript)
4. Enable **DataStore** in Game Settings
5. Press **Play** and test!

**The script will automatically connect to your manually-created UI elements!**
