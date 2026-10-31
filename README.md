<div align="center">

# Obsidian UI

A clean, draggable, keybind-driven UI library for Roblox.
Split into separate files so you can host, version and update each piece independently.

![Lua](https://img.shields.io/badge/Lua-Luau-blue?logo=lua&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Roblox-000000?logo=roblox&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)
![Status](https://img.shields.io/badge/status-active-success)

</div>

---

## Structure

```
Library.lua            core library — windows, tabs, elements, cursor, tooltips
Addons/
  ├─ ThemeManager.lua   theme save/load, built-in color schemes, contrast checker
  ├─ SaveManager.lua    config save/load, autoload, per-game config folders
  └─ Icons.lua          Lucide icon spritesheets
Example.lua             full working example — copy, strip, go
```

## Quick start

```lua
local repo = "https://raw.githubusercontent.com/nervement/libr/main/"

local Library      = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager  = loadstring(game:HttpGet(repo .. "Addons/ThemeManager.lua"))()
local SaveManager   = loadstring(game:HttpGet(repo .. "Addons/SaveManager.lua"))()

local Window = Library:CreateWindow({
    Title = "My Script",
    Footer = "v1.0",
    NotifySide = "Right",
})

local Tab = Window:AddTab("Main", "house")
local Box = Tab:AddGroupbox({ Name = "General" })

Box:AddToggle("MyToggle", {
    Text = "Enable feature",
    Default = false,
    Callback = function(Value)
        print("toggled:", Value)
    end,
})

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:SetFolder("MyScriptHub")
SaveManager:BuildConfigSection(Tab)
ThemeManager:ApplyToTab(Tab)
```

See **[Example.lua](Example.lua)** for a complete walkthrough of every element.

## Elements

| Element | Notes |
|---|---|
| `AddToggle` / `AddCheckbox` | switch or checkbox, chainable into `:AddColorPicker` / `:AddKeyPicker` |
| `AddButton` | supports sub-buttons and double-click |
| `AddSlider` | custom display formatting via `FormatDisplayValue` |
| `AddDropdown` | single, multi-select, searchable, and **dictionary values** (`{ key = "Label" }`) |
| `AddInput` | numeric-only, finished-only, placeholder text |
| `AddColorPicker` | optional transparency |
| `AddKeyPicker` | Toggle / Hold / Press / Always modes |
| `AddLabel` / `AddDivider` | layout helpers |
| `AddDraggableLabel` | floating watermark-style label |

## Window features

- Resizable & draggable, with edge snapping
- Adjustable corner radius at runtime (`Window:SetCornerRadius`)
- Always-on-top mode (`Window:SetAlwaysOnTop`)
- DPI scaling (`Library:SetDPIScale`)
- Built-in search across all tabs
- Key system tab (`Window:AddKeyTab`)

## Addons

**ThemeManager** — save, load and switch color schemes, with a built-in contrast checker (`GetContrastReport`) so your custom themes stay readable.

**SaveManager** — per-game and per-place config folders, autoload on startup, and automatic ignoring of theme/keybind settings so configs stay clean.

## Credits

- Based on the Obsidian UI library
- Structure/examples inspired by [Obsidian Ui](https://github.com/deividcomsono/Obsidian/blob/main/Library.lua)
- Lucide icons via [lucide-roblox](https://github.com/mstudio45/lucide-roblox)
- Made by [nervement]
- Discord: [Click>](https://discord.gg/C6XJdUA3r)
