-- Example script for this fork of Obsidian UI
-- Based on https://github.com/mstudio45/LinoriaLib/blob/main/Example.lua style examples
-- Adjusted to match THIS library's actual API (some methods present in other
-- Obsidian forks, like Library.KeybindMenu:SetVisibilityControl, do not exist here)

local repo = "https://raw.githubusercontent.com/YOUR-USERNAME/YOUR-REPO/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "Addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "Addons/SaveManager.lua"))()

-- If you're testing locally with the split files instead of GitHub:
-- local Library = loadstring(readfile("Library.lua"))()
-- local ThemeManager = loadstring(readfile("Addons/ThemeManager.lua"))()
-- local SaveManager = loadstring(readfile("Addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

Library.ForceCheckbox = false -- Forces AddToggle to behave like AddCheckbox
Library.ShowToggleFrameInKeybinds = true -- Shows a toggle inside the keybind menu for Toggle-mode keybinds (good for mobile)

local Window = Library:CreateWindow({
	-- Set Center to true if you want the menu to appear in the center
	-- Set AutoShow to true if you want the menu to appear when it is created
	-- Set Resizable to true if you want an in-game resizable window
	-- Set MobileButtonsSide to "Left" or "Right" for the UI toggle/lock buttons on mobile
	-- Set ShowCustomCursor to false if you don't want the library's cursor
	-- Set AlwaysOnTop to true to render above Roblox core blur (executor only)
	-- NotifySide = "Left" / "Right"
	-- Position and Size are valid too, but you don't need them unless changing defaults

	Title = "mspaint",
	Footer = "version: example",
	Icon = 95816097006870, -- asset id, or a Lucide icon name string e.g. "house"
	NotifySide = "Right",
	ShowCustomCursor = true,
	CornerRadius = 4,
})

-- CALLBACK NOTE:
-- Passing callbacks inline (Callback = function(Value) ... end) works.
-- Using Toggles/Options.INDEX:OnChanged(function() ... end) afterwards is recommended
-- so your UI setup code stays separate from your logic code.

-- You can find more icon names at https://lucide.dev/
local Tabs = {
	Main = Window:AddTab("Main", "user"),
	Key = Window:AddKeyTab("Key System"),
	["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}

--[[
Warning box example (title and text support rich text formatting):

Tabs["UI Settings"]:UpdateWarningBox({
	Visible = true,
	Title = "Warning",
	Text = "This is a warning box!",
})
--]]

-- Groupbox and Tabbox share the same element-adding functions
-- (except Tabbox tabs: call the functions on Tabbox:AddTab(Name) instead)
local LeftGroupBox = Tabs.Main:AddGroupbox({
	Side = "Left", -- case-insensitive
	Name = "Groupbox",
	Description = "boxes",
	IconName = "boxes",
	-- Collapsed = false,
	-- DisableCollapsing = false,
})

-- Shorthand for the same thing:
-- local LeftGroupBox = Window.Tabs.Main:AddLeftGroupbox("Groupbox", "boxes")

--[[
local TabBox = Tabs.Main:AddLeftTabbox()
local Tab1 = TabBox:AddTab("Tab 1")
local Tab2 = TabBox:AddTab("Tab 2")
-- You can now call AddToggle, AddSlider, etc. on the tabs added to the Tabbox
]]

LeftGroupBox:AddToggle("MyToggle", {
	Text = "This is a toggle",
	Tooltip = "This is a tooltip",
	DisabledTooltip = "I am disabled!",

	Default = true,
	Disabled = false,
	Visible = true,
	Risky = false, -- makes the text red (Library.Scheme.Red)

	Callback = function(Value)
		print("[cb] MyToggle changed to:", Value)
	end,
})
	:AddColorPicker("ColorPicker1", {
		Default = Color3.new(1, 0, 0),
		Title = "Some color1",
		Transparency = 0,

		Callback = function(Value)
			print("[cb] Color changed!", Value)
		end,
	})
	:AddColorPicker("ColorPicker2", {
		Default = Color3.new(0, 1, 0),
		Title = "Some color2",

		Callback = function(Value)
			print("[cb] Color changed!", Value)
		end,
	})

-- Toggles.MyToggle.Value reads the current state
Toggles.MyToggle:OnChanged(function()
	print("MyToggle changed to:", Toggles.MyToggle.Value)
end)

Toggles.MyToggle:SetValue(false)

LeftGroupBox:AddCheckbox("MyCheckbox", {
	Text = "This is a checkbox",
	Tooltip = "This is a tooltip",
	DisabledTooltip = "I am disabled!",

	Default = true,
	Disabled = false,
	Visible = true,
	Risky = false,

	Callback = function(Value)
		print("[cb] MyCheckbox changed to:", Value)
	end,
})

Toggles.MyCheckbox:OnChanged(function()
	print("MyCheckbox changed to:", Toggles.MyCheckbox.Value)
end)

--[[
	Groupbox:AddButton
	You can chain :AddButton on a button to add a SubButton.
]]
local MyButton = LeftGroupBox:AddButton({
	Text = "Button",
	Func = function()
		print("You clicked a button!")
	end,
	DoubleClick = false,

	Tooltip = "This is the main button",
	DisabledTooltip = "I am disabled!",

	Disabled = false,
	Visible = true,
	Risky = false,
})

local MyButton2 = MyButton:AddButton({
	Text = "Sub button",
	Func = function()
		print("You clicked a sub button!")
	end,
	DoubleClick = true, -- requires a double click to trigger
	Tooltip = "This is the sub button",
	DisabledTooltip = "I am disabled!",
})

local MyDisabledButton = LeftGroupBox:AddButton({
	Text = "Disabled Button",
	Func = function()
		print("You somehow clicked a disabled button!")
	end,
	DoubleClick = false,
	Tooltip = "This is a disabled button",
	DisabledTooltip = "I am disabled!",
	Disabled = true,
})

LeftGroupBox:AddLabel("This is a label")
LeftGroupBox:AddLabel("This is a label\n\nwhich wraps its text!", true)
LeftGroupBox:AddLabel("This is a label exposed to Labels", true, "TestLabel")
LeftGroupBox:AddLabel("SecondTestLabel", {
	Text = "This is a label made with table options and an index",
	DoesWrap = true,
})

-- Options.TestLabel:SetText("changed!")

LeftGroupBox:AddDivider()

--[[
	Groupbox:AddSlider
	Compact hides the title label.
	HideMax shows only the current value instead of "value / max".
]]
LeftGroupBox:AddSlider("MySlider", {
	Text = "This is my slider!",
	Default = 0,
	Min = 0,
	Max = 5,
	Rounding = 1,
	Compact = false,

	Callback = function(Value)
		print("[cb] MySlider was changed! New value:", Value)
	end,

	Tooltip = "I am a slider!",
	DisabledTooltip = "I am disabled!",

	Disabled = false,
	Visible = true,
})

Options.MySlider:OnChanged(function()
	print("MySlider was changed! New value:", Options.MySlider.Value)
end)

Options.MySlider:SetValue(3)

LeftGroupBox:AddSlider("MySlider2", {
	Text = "This is my custom display slider!",
	Default = 0,
	Min = 0,
	Max = 5,
	Rounding = 0,
	Compact = false,

	FormatDisplayValue = function(slider, value)
		if value == slider.Max then return "Everything" end
		if value == slider.Min then return "Nothing" end
		-- return nil to fall back to default formatting
	end,

	Tooltip = "I am a slider!",
	DisabledTooltip = "I am disabled!",

	Disabled = false,
	Visible = true,
})

LeftGroupBox:AddInput("MyTextbox", {
	Default = "My textbox!",
	Numeric = false,
	Finished = false, -- only fire Callback on Enter
	ClearTextOnFocus = true,

	Text = "This is a textbox",
	Tooltip = "This is a tooltip",
	Placeholder = "Placeholder text",
	-- MaxLength = 32,

	Callback = function(Value)
		print("[cb] Text updated. New text:", Value)
	end,
})

Options.MyTextbox:OnChanged(function()
	print("Text updated. New text:", Options.MyTextbox.Value)
end)

local DropdownGroupBox = Tabs.Main:AddGroupbox({
	Side = "Right",
	Name = "Dropdowns",
})

DropdownGroupBox:AddDropdown("MyDropdown", {
	Values = { "This", "is", "a", "dropdown" },
	Default = 1,
	Multi = false,

	Text = "A dropdown",
	Tooltip = "This is a tooltip",
	DisabledTooltip = "I am disabled!",
	Searchable = false,

	Callback = function(Value)
		print("[cb] Dropdown got changed. New value:", Value)
	end,

	Disabled = false,
	Visible = true,
})

Options.MyDropdown:OnChanged(function()
	print("Dropdown got changed. New value:", Options.MyDropdown.Value)
end)

Options.MyDropdown:SetValue("This")

DropdownGroupBox:AddDropdown("MySearchableDropdown", {
	Values = { "This", "is", "a", "searchable", "dropdown" },
	Default = 1,
	Multi = false,
	Text = "A searchable dropdown",
	Searchable = true,

	Callback = function(Value)
		print("[cb] Dropdown got changed. New value:", Value)
	end,
})

DropdownGroupBox:AddDropdown("MyDisplayFormattedDropdown", {
	Values = { "This", "is", "a", "formatted", "dropdown" },
	Default = 1,
	Multi = false,
	Text = "A display formatted dropdown",

	FormatDisplayValue = function(Value)
		if Value == "formatted" then
			return "display formatted" -- shown text only; .Value still returns "formatted"
		end
		return Value
	end,

	Callback = function(Value)
		print("[cb] Display formatted dropdown got changed. New value:", Value)
	end,
})

-- Multi dropdowns
DropdownGroupBox:AddDropdown("MyMultiDropdown", {
	Values = { "This", "is", "a", "dropdown" },
	Default = 1,
	Multi = true,
	Text = "A multi dropdown",
	Tooltip = "This is a tooltip",

	Callback = function(Value)
		print("[cb] Multi dropdown got changed:")
		for key, value in next, Options.MyMultiDropdown.Value do
			print(key, value)
		end
	end,
})

Options.MyMultiDropdown:SetValue({
	This = true,
	is = true,
})

--[[
	Dictionary values (key = identity, value = display label).
	Use this when you need stable backend IDs in .Value/OnChanged while
	showing human-readable labels. Multi dropdowns still store { [key] = true }.
]]
DropdownGroupBox:AddDropdown("MyDictionaryDropdown", {
	Values = {
		item01 = "Excalibur",
		item05 = "Aegis Shield",
		item06 = "Wooden Club",
	},
	Default = "item01", -- must be a key, not the label
	Multi = true,

	Text = "A dictionary dropdown",
	Tooltip = "Keys are selected; values are labels only",
	DisabledValues = { "item05" },

	Callback = function(Value)
		print("[cb] Dictionary dropdown got changed:")
		for Key in Value do
			local Label = Options.MyDictionaryDropdown.Values[Key]
			print(Key, "->", Label)
		end
	end,
})

DropdownGroupBox:AddDropdown("MyDisabledDropdown", {
	Values = { "This", "is", "a", "dropdown" },
	Default = 1,
	Text = "A disabled dropdown",
	Disabled = true,
})

DropdownGroupBox:AddDropdown("MyDisabledValueDropdown", {
	Values = { "This", "is", "a", "dropdown", "with", "disabled", "value" },
	DisabledValues = { "disabled" },
	-- KeepDisabledValuePosition = true, -- keep disabled entries in place (default moves them to the end)
	Default = 1,
	Text = "A dropdown with disabled value",
})

DropdownGroupBox:AddDropdown("MyVeryLongDropdown", {
	Values = {
		"This", "is", "a", "very", "long", "dropdown", "with", "a",
		"lot", "of", "values", "but", "you", "can", "see", "more", "than", "8", "values",
	},
	Default = 1,
	MaxVisibleDropdownItems = 12, -- default: 8
	Text = "A very long dropdown",
})

DropdownGroupBox:AddDropdown("MyPlayerDropdown", {
	SpecialType = "Player",
	ExcludeLocalPlayer = true,
	Text = "A player dropdown",

	Callback = function(Value)
		print("[cb] Player dropdown got changed:", Value)
	end,
})

DropdownGroupBox:AddDropdown("MyTeamDropdown", {
	SpecialType = "Team",
	Text = "A team dropdown",

	Callback = function(Value)
		print("[cb] Team dropdown got changed:", Value)
	end,
})

-- ColorPicker can also be chained off a Label or a Toggle
LeftGroupBox:AddLabel("Color"):AddColorPicker("ColorPicker", {
	Default = Color3.new(0, 1, 0),
	Title = "Some color",
	Transparency = 0,

	Callback = function(Value)
		print("[cb] Color changed!", Value)
	end,
})

Options.ColorPicker:OnChanged(function()
	print("Color changed!", Options.ColorPicker.Value)
	print("Transparency changed!", Options.ColorPicker.Transparency)
end)

Options.ColorPicker:SetValueRGB(Color3.fromRGB(0, 255, 140))

LeftGroupBox:AddLabel("Keybind"):AddKeyPicker("KeyPicker", {
	-- SyncToggleState only works when chained off a toggle
	Default = "MB2",
	SyncToggleState = false,
	Mode = "Toggle", -- Always, Toggle, Hold, Press

	Text = "Auto lockpick safes",
	NoUI = false, -- hide from the keybind menu

	Callback = function(Value)
		print("[cb] Keybind clicked!", Value)
	end,

	ChangedCallback = function(NewKey, NewModifiers)
		print("[cb] Keybind changed!", NewKey, table.unpack(NewModifiers or {}))
	end,
})

-- OnClick only fires when the keybind is pressed and the mode is Toggle
Options.KeyPicker:OnClick(function()
	print("Keybind clicked!", Options.KeyPicker:GetState())
end)

Options.KeyPicker:OnChanged(function()
	print("Keybind changed!", Options.KeyPicker.Value, table.unpack(Options.KeyPicker.Modifiers or {}))
end)

task.spawn(function()
	while task.wait(1) do
		if Library.Unloaded then
			break
		end

		if Options.KeyPicker:GetState() then
			print("KeyPicker is being held down")
		end
	end
end)

Options.KeyPicker:SetValue({ "MB2", "Hold" })

local KeybindNumber = 0

LeftGroupBox:AddLabel("Press Keybind"):AddKeyPicker("KeyPicker2", {
	Default = "X",
	Mode = "Press",
	WaitForCallback = false, -- locks the keybind during Callback/OnChanged execution
	Text = "Increase Number",

	Callback = function()
		KeybindNumber = KeybindNumber + 1
		print("[cb] Keybind clicked! Number increased to:", KeybindNumber)
	end,
})

local LeftGroupBox2 = Tabs.Main:AddGroupbox({
	Side = "Left",
	Name = "Groupbox #2",
})
LeftGroupBox2:AddLabel(
	"This label spans multiple lines! We're gonna run out of UI space...\nJust kidding! Scroll down!\n\n\nHello from below!",
	true
)

local TabBox = Tabs.Main:AddRightTabbox()

local Tab1 = TabBox:AddTab("Tab 1")
Tab1:AddToggle("Tab1Toggle", { Text = "Tab1 Toggle" })

local Tab2 = TabBox:AddTab("Tab 2")
Tab2:AddToggle("Tab2Toggle", { Text = "Tab2 Toggle" })

Library:OnUnload(function()
	print("Unloaded!")
end)

Tabs.Key:AddLabel({
	Text = "Key: Banana",
	DoesWrap = true,
	Size = 16,
})

Tabs.Key:AddKeyBox(function(ReceivedKey)
	-- you implement your own key check inside the callback
	local Success = ReceivedKey == "Banana"

	print("Expected Key: Banana - Received Key:", ReceivedKey, "| Success:", Success)
	Library:Notify({
		Title = "Expected Key: Banana",
		Description = "Received Key: " .. ReceivedKey .. "\nSuccess: " .. tostring(Success),
		Time = 4,
	})
end)

Library:AddDraggableLabel("This is a Draggable Label")

-- UI Settings tab
local MenuGroup = Tabs["UI Settings"]:AddGroupbox({
	Side = "Left",
	Name = "Menu",
	IconName = "wrench",
})

-- NOTE: unlike some other Obsidian forks, there is no separate
-- Library.KeybindMenu object here — the keybind panel's visibility
-- is just Library.KeybindFrame.Visible, toggled via this option.
MenuGroup:AddToggle("KeybindMenuOpen", {
	Default = Library.KeybindFrame.Visible,
	Text = "Open Keybind Menu",
	Callback = function(value)
		Library.KeybindFrame.Visible = value
	end,
})
MenuGroup:AddToggle("ShowCustomCursor", {
	Text = "Custom Cursor",
	Default = Library.ShowCustomCursor,
	Callback = function(Value)
		Library.ShowCustomCursor = Value
	end,
})
MenuGroup:AddToggle("AlwaysOnTop", {
	Text = "Always On Top",
	Default = Window.AlwaysOnTop,
	Callback = function(Value)
		Window:SetAlwaysOnTop(Value)
	end,
})
MenuGroup:AddDropdown("NotificationSide", {
	Values = { "Left", "Right" },
	Default = "Right",
	Text = "Notification Side",

	Callback = function(Value)
		Library:SetNotifySide(Value)
	end,
})
MenuGroup:AddDropdown("DPIDropdown", {
	Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
	Default = "100%",
	Text = "DPI Scale",

	Callback = function(Value)
		Value = Value:gsub("%%", "")
		Library:SetDPIScale(tonumber(Value))
	end,
})

MenuGroup:AddSlider("UICornerSlider", {
	Text = "Corner Radius",
	Default = Library.CornerRadius,
	Min = 0,
	Max = 20,
	Rounding = 0,
	Callback = function(value)
		Window:SetCornerRadius(value)
	end,
})

MenuGroup:AddDivider()
MenuGroup:AddLabel("Menu bind")
	:AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })

MenuGroup:AddButton("Unload", function()
	Library:Unload()
end)

Library.ToggleKeybind = Options.MenuKeybind -- use the keypicker as the menu toggle key

-- Addons:
-- SaveManager (config save/load system)
-- ThemeManager (theme save/load system)

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

-- Don't let configs also save the active theme
SaveManager:IgnoreThemeSettings()

-- Don't let the menu keybind itself be saved per-config
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })

-- Example: shared themes folder, per-game config subfolder
ThemeManager:SetFolder("MyScriptHub")
SaveManager:SetFolder("MyScriptHub/specific-game")
SaveManager:SetSubFolder("specific-place") -- optional: for games with multiple places

SaveManager:BuildConfigSection(Tabs["UI Settings"])
ThemeManager:ApplyToTab(Tabs["UI Settings"])

SaveManager:LoadAutoloadConfig()
