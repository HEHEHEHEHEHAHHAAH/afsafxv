# K-Pop Idol Card Battle - Roblox UI System

A complete, modern, mobile-friendly UI system for a K-Pop Idol Card Battle game in Roblox.

## 🌟 Features

### 🏠 Main Menu UI
- Clean, modern lobby screen with navigation buttons
- Buttons for Battle, Summon, Inventory, Shop, and Quests
- Smooth animations and hover effects
- Responsive design with shadows and gradients

### 🎰 Summon/Banner System (MOST IMPORTANT)
**Three Banner Types:**
1. **Main Banner (Generation)** - Standard rate-up banner
2. **Event Banner (Limited)** - Special limited-time events with animated sparkles and gold/red gradient
3. **Standard Banner** - Permanent summoning

**Features:**
- Large featured idol card display
- Countdown timers (shows days, hours, minutes remaining)
- Rate-up indicators
- Pity counter display (e.g., 32/70)
- Guaranteed featured notification with glow animation
- Pull x1 and Pull x10 buttons with gem costs
- Tab switching between banners
- Special effects for Limited banners (sparkles, unique borders)

### 🎁 Pack Opening Animation
Complete animation sequence:
1. Screen darkens with blur effect
2. Pack appears in center with scale animation
3. Shake animation builds anticipation
4. Flash light effect
5. Card reveal with flip animation
6. Rarity-based glow effects:
   - **Common** → Gray glow
   - **Rare** → Blue glow
   - **Epic** → Purple glow
   - **Legendary** → Gold glow with particles
   - **Mythic** → Rainbow gradient with sparkles and particles
7. Skip button for faster reveals
8. Tap to continue after animation

### 🎒 Inventory UI
- Grid layout with 4 columns (configurable)
- Scrollable card collection
- Rarity-colored borders for each card
- Filter dropdown (All, Common, Rare, Epic, Legendary, Mythic)
- Sort options (Power, Level, Newest, Rarity)
- Card counter display
- Click cards to open detail panel

**Detail Panel:**
- Large card image
- Card name and rarity
- Stats: HP, Vocal, Dance, Charisma, Level
- Upgrade button
- Set as Active button
- Rarity-colored border

### 🛒 Shop UI
**Two Tabs:**
1. **Gems Purchase** - Real money purchases (mock prices)
2. **Coins Purchase** - Gem-to-coins conversion

**Features:**
- Currency display (Gems and Coins)
- Multiple package tiers with bonus amounts
- "POPULAR" and "BEST VALUE" tags
- Special visual effects for featured packages
- Hover animations on purchase buttons
- Gradient borders for premium packages

### 💎 Pity System
- Visual pity counter for each banner
- Progress bar showing pity progress
- Glowing animation when close to pity (80%+)
- Guaranteed featured notification
- Separate pity for Main and Event banners

## 🎨 Design System

### Rarity Colors
```lua
Common    → RGB(128, 128, 128)  -- Gray
Rare      → RGB(70, 130, 255)   -- Blue
Epic      → RGB(150, 70, 255)   -- Purple
Legendary → RGB(255, 215, 0)    -- Gold
Mythic    → Rainbow gradient    -- Animated
```

### UI Theme
- **Background**: Dark theme (RGB 20, 20, 30)
- **Panels**: Slightly lighter (RGB 30, 30, 45)
- **Accent**: K-Pop Pink (RGB 255, 100, 150)
- **Text**: White/Light Gray
- **Corners**: Rounded with UICorner
- **Borders**: UIStroke with consistent thickness
- **Shadows**: Subtle drop shadows on buttons

### Animation Timing
- **Fast**: 0.15s - Quick interactions
- **Normal**: 0.3s - Standard transitions
- **Slow**: 0.5s - Emphasis animations
- **Pack Open**: 2.0s - Full animation sequence
- **Card Reveal**: 1.5s - Card flip animation

## 📁 File Structure

```
workspace/
├── ReplicatedStorage/
│   ├── Shared/
│   │   └── DesignConstants.lua        # All design constants and colors
│   └── Modules/
│       └── UI/
│           ├── UIController.lua       # Main UI navigation controller
│           ├── UIAnimations.lua       # Animation utilities
│           └── UIBuilder.lua          # UI element builder utilities
│
└── StarterGui/
    └── MainUI/
        ├── MainMenuFrame.lua          # Main menu screen
        ├── SummonFrame.lua            # Summon/banner screen
        ├── PackOpeningFrame.lua       # Pack opening animations
        ├── InventoryFrame.lua         # Inventory screen
        ├── ShopFrame.lua              # Shop screen
        ├── BattleFrame.lua            # Battle screen (placeholder)
        └── MainUIScript.lua           # Main initialization script
```

## 🚀 Installation

### In Roblox Studio:

1. **Create the folder structure:**
   - In `ReplicatedStorage`, create folders: `Shared` and `Modules/UI`
   - In `StarterGui`, create folder: `MainUI`

2. **Add the modules:**
   - Copy all `.lua` files from `ReplicatedStorage/` to their respective folders
   - These should be `ModuleScript` objects in Roblox

3. **Add the UI scripts:**
   - Copy all `.lua` files from `StarterGui/MainUI/` to the `MainUI` folder
   - Frame creators (MainMenuFrame, SummonFrame, etc.) should be `ModuleScript` objects
   - `MainUIScript.lua` should be a `LocalScript` object

4. **Run the game:**
   - Press Play in Roblox Studio
   - The UI will automatically initialize when the player spawns

## 🎮 Usage

### Basic Navigation
The UI system automatically handles navigation between screens. Players can:
- Click menu buttons to navigate to different screens
- Use back buttons to return to the main menu
- All transitions are animated smoothly

### Summoning Cards
1. Navigate to the Summon screen
2. Select a banner tab (Main, Event, or Standard)
3. Click "Pull x1" or "Pull x10"
4. Watch the pack opening animation
5. View your new card with rarity effects
6. Tap to continue back to summon screen

### Managing Inventory
1. Navigate to the Inventory screen
2. Use filters to view specific rarities
3. Sort cards by different criteria
4. Click any card to view details
5. Upgrade or set cards as active from detail panel

### Purchasing Items
1. Navigate to the Shop screen
2. Switch between Gems and Coins tabs
3. View available packages
4. Click purchase buttons to buy (mock system)

## 🔧 Customization

### Changing Colors
Edit `DesignConstants.lua` in `ReplicatedStorage/Shared/`:
```lua
DesignConstants.RarityColors = {
    Common = Color3.fromRGB(128, 128, 128),
    -- Modify as needed
}
```

### Adjusting Pity Counts
Edit `DesignConstants.lua`:
```lua
DesignConstants.PityCounts = {
    MainBanner = 70,      -- Change to your preferred count
    EventBanner = 70,
    FeaturedBanner = 50
}
```

### Modifying Grid Layout
Edit `DesignConstants.lua`:
```lua
DesignConstants.InventoryGrid = {
    Columns = 4,          -- Number of columns
    CellPadding = UDim2.new(0, 10, 0, 10),
    CellSize = UDim2.new(0, 120, 0, 160)
}
```

### Adding Real Card Data
Replace placeholder card data in the scripts with your actual card database:
```lua
-- Example in InventoryFrame.lua
local card = UIBuilder.CreateCard(cardData.Rarity, {
    CardName = cardData.Name,
    Image = cardData.ImageId,  -- Use actual asset IDs
    -- Add more properties
})
```

## 📱 Mobile Optimization

The UI is designed to be mobile-friendly:
- All buttons are appropriately sized for touch
- Layouts use scale-based sizing (UDim2)
- Text is readable on small screens
- Scrolling works smoothly on mobile
- No hover-only interactions (all work with tap)

## ⚡ Performance

### Optimizations Included:
- Efficient tween management
- Cleanup of animations and effects
- ZIndex layering to reduce overdraw
- Canvas size auto-calculation for scrolling frames
- Event connections properly managed

### Tips:
- Limit the number of cards displayed at once in inventory
- Consider pagination for very large collections
- Use texture atlases for card images
- Implement lazy loading for off-screen cards

## 🎯 Gacha/Pull Rates

Example rates implemented in the summon system:
```lua
Common:    50%
Rare:      30%
Epic:      15%
Legendary:  4%
Mythic:     1%
```

Modify these in `MainUIScript.lua` under the summon button logic.

## 🔮 Future Enhancements

Suggestions for expansion:
1. **Battle System**: Implement the full battle mechanics
2. **Quests System**: Add quest tracking and rewards
3. **Team Builder**: Allow players to create teams of cards
4. **Card Fusion**: Combine duplicate cards for upgrades
5. **Achievement System**: Track milestones and rewards
6. **Social Features**: Friend lists, card trading
7. **Sound Effects**: Add audio feedback for all actions
8. **Localization**: Support multiple languages
9. **Daily Rewards**: Login bonuses and calendars
10. **Live Events**: Time-limited challenges

## 🐛 Known Limitations

- Battle system is a placeholder
- Card images use placeholders (empty strings)
- Purchase buttons don't connect to actual payment systems
- No backend integration (cards reset on rejoin)
- Timer values are examples (not saved)
- Gacha rates are client-side (should be server-side in production)

## 📝 Best Practices

### For Production Use:
1. **Move gacha logic to server** - Prevent client-side manipulation
2. **Implement data persistence** - Save player inventory and currency
3. **Add security** - Validate all purchases server-side
4. **Rate limiting** - Prevent spam pulling
5. **Asset loading** - Load card images from proper asset IDs
6. **Error handling** - Add try-catch for all operations
7. **Logging** - Track user actions for analytics
8. **Testing** - Test on multiple devices and screen sizes

## 📄 License

This is a custom UI system created for a K-Pop Idol Card Battle game. Modify and use as needed for your project.

## 🤝 Contributing

To extend or modify:
1. Follow the existing code structure
2. Maintain consistent naming conventions
3. Use the DesignConstants for all styling
4. Add comments to complex logic
5. Test on both PC and mobile

## 📞 Support

For issues or questions:
- Check the code comments in each module
- Review the DesignConstants.lua for all configurable values
- Ensure all dependencies are properly placed in the hierarchy

---

**Built with ❤️ for K-Pop fans and Roblox developers**

*Version 1.0.0*
