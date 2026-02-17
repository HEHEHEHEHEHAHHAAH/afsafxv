# 🚀 Quick Installation Guide

## Step-by-Step Setup in Roblox Studio

### 1. Prepare Your Game
1. Open Roblox Studio
2. Create a new Place or open an existing one
3. Make sure you're in Edit mode

### 2. Create Folder Structure

#### In ReplicatedStorage:
1. Right-click `ReplicatedStorage` in Explorer
2. Insert a `Folder`, name it `Shared`
3. Insert another `Folder`, name it `Modules`
4. Inside `Modules`, insert a `Folder`, name it `UI`

Your hierarchy should look like:
```
ReplicatedStorage
├── Shared
└── Modules
    └── UI
```

#### In StarterGui:
1. Right-click `StarterGui` in Explorer
2. Insert a `Folder`, name it `MainUI`

Your hierarchy should look like:
```
StarterGui
└── MainUI
```

### 3. Add the Module Scripts

#### In ReplicatedStorage/Shared:
1. Right-click `Shared` folder
2. Insert a `ModuleScript`
3. Rename it to `DesignConstants`
4. Open the script and paste the contents from `/ReplicatedStorage/Shared/DesignConstants.lua`

#### In ReplicatedStorage/Modules/UI:
1. Insert `ModuleScript`, name it `UIAnimations`, paste from `/ReplicatedStorage/Modules/UI/UIAnimations.lua`
2. Insert `ModuleScript`, name it `UIController`, paste from `/ReplicatedStorage/Modules/UI/UIController.lua`
3. Insert `ModuleScript`, name it `UIBuilder`, paste from `/ReplicatedStorage/Modules/UI/UIBuilder.lua`

#### In StarterGui/MainUI:
Insert the following as `ModuleScript`:
1. `MainMenuFrame` - paste from `/StarterGui/MainUI/MainMenuFrame.lua`
2. `SummonFrame` - paste from `/StarterGui/MainUI/SummonFrame.lua`
3. `PackOpeningFrame` - paste from `/StarterGui/MainUI/PackOpeningFrame.lua`
4. `InventoryFrame` - paste from `/StarterGui/MainUI/InventoryFrame.lua`
5. `ShopFrame` - paste from `/StarterGui/MainUI/ShopFrame.lua`
6. `BattleFrame` - paste from `/StarterGui/MainUI/BattleFrame.lua`

**IMPORTANT:** Insert this one as a `LocalScript`:
7. `MainUIScript` (LocalScript) - paste from `/StarterGui/MainUI/MainUIScript.lua`

### 4. Verify Structure

Your final hierarchy should look like this:

```
ReplicatedStorage
├── Shared
│   └── DesignConstants (ModuleScript)
└── Modules
    └── UI
        ├── UIAnimations (ModuleScript)
        ├── UIController (ModuleScript)
        └── UIBuilder (ModuleScript)

StarterGui
└── MainUI
    ├── MainMenuFrame (ModuleScript)
    ├── SummonFrame (ModuleScript)
    ├── PackOpeningFrame (ModuleScript)
    ├── InventoryFrame (ModuleScript)
    ├── ShopFrame (ModuleScript)
    ├── BattleFrame (ModuleScript)
    └── MainUIScript (LocalScript) ← MUST BE LocalScript!
```

### 5. Test the UI

1. Press the **Play** button in Roblox Studio
2. The UI should automatically load when your character spawns
3. You should see the main menu with all navigation buttons

### 6. Common Issues

#### Issue: "Module not found" error
**Solution:** 
- Check that all ModuleScripts are in the correct folders
- Verify folder names match exactly (case-sensitive)
- Make sure `MainUIScript` is a LocalScript, not a ModuleScript

#### Issue: UI doesn't appear
**Solution:**
- Check that `MainUIScript` is a LocalScript in `StarterGui/MainUI`
- Open Output window (View → Output) to see any error messages
- Verify all modules loaded by checking for print statements

#### Issue: Buttons don't work
**Solution:**
- Make sure you're testing in Play mode, not Run mode
- Check that MainUIScript completed initialization (look for "K-Pop Idol Card Battle UI System initialized!" in Output)

#### Issue: Animations are laggy
**Solution:**
- Lower your graphics settings in Roblox Studio
- Test in actual Roblox client (not Studio) for better performance
- Reduce the number of particle effects in high-rarity card reveals

### 7. Customization

After installation, you can customize:

1. **Colors**: Edit `ReplicatedStorage/Shared/DesignConstants`
2. **Layout**: Modify grid sizes and positions in `DesignConstants`
3. **Timing**: Adjust animation speeds in `DesignConstants`
4. **Text**: Change any button text or labels in the Frame modules

### 8. Next Steps

- Replace placeholder card images with your actual assets
- Implement server-side gacha logic
- Add data persistence (DataStores)
- Connect shop purchases to actual payment systems (if applicable)
- Build out the Battle system
- Add sound effects and music

## 🎨 Asset Recommendations

For best results, prepare these assets:
- **Card Images**: 500x700px PNG files
- **Pack Images**: 300x400px PNG files
- **Background Images**: 1920x1080px or larger
- **UI Icons**: 128x128px PNG files with transparency

Upload these to Roblox and use their Asset IDs in the image properties.

## 📞 Need Help?

1. Check the main `ROBLOX_UI_README.md` for detailed documentation
2. Review code comments in each module
3. Check Roblox DevForum for general Roblox scripting help
4. Verify all scripts are error-free in the Output window

---

**Happy Creating! 🎉**
