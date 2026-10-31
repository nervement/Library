# Структура

- Library.lua — ядро (окна, табы, элементы, курсор, тултипы и т.д.)
- Addons/ThemeManager.lua — темы (сохранение/загрузка, контраст)
- Addons/SaveManager.lua — конфиги (сейвы настроек, автозагрузка)
- Addons/Icons.lua — Lucide-иконки (спрайтшиты)

# Как собрать обратно (пример loadstring-загрузчика)

local Library = loadstring(readfile("Library.lua"))()
local ThemeManager = loadstring(readfile("Addons/ThemeManager.lua"))()
local SaveManager = loadstring(readfile("Addons/SaveManager.lua"))()

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

-- дальше как обычно: Library:CreateWindow{...}
