-- =================================
-- ANHDEPZAI UI LIBRARY
-- Version: 1.0
-- GameGuardian Lua
-- =================================

if not gg then
    print("Please run inside GameGuardian!")
    return
end

local ROOT = "/sdcard/ANHDEPZAI"

local function loadModule(path)
    local file, err = loadfile(path)

    if not file then
        gg.alert("Lỗi tải thư viện:\n" .. tostring(err))
        os.exit()
    end

    return file()
end

local Core = loadModule(ROOT .. "/src/core.lua")
local Theme = loadModule(ROOT .. "/src/theme.lua")
local Widgets = loadModule(ROOT .. "/src/widgets.lua")
local Menu = loadModule(ROOT .. "/src/menu.lua")

gg.toast("ANHDEPZAI UI LOADED")

while true do

    if gg.isVisible(true) then

        gg.setVisible(false)

        Menu.run(Core, Theme, Widgets)

    end

    gg.sleep(100)

end