
-- =========================================
-- ANHDEPZAI UI LIBRARY V2.0
-- GAMEGUARDIAN | LUA 5.3
-- =========================================

if not gg then
    print("Run inside GameGuardian!")
    return
end

local function exists(path)
    local f = io.open(path, "r")
    if f then
        f:close()
        return true
    end
    return false
end

-- Tìm thư mục chứa main.lua
local scriptPath = gg.getFile()
local scriptDir = scriptPath:match("^(.*)/[^/]+$")

local roots = {
    scriptDir,
    "/sdcard/Download/anhdepzai1-main",
    "/sdcard/Download/anhdepzai-main",
    "/sdcard/ANHDEPZAI"
}

local ROOT = nil

for _, path in ipairs(roots) do
    if path and exists(path .. "/src/core.lua") then
        ROOT = path
        break
    end
end

if not ROOT then
    gg.alert(
        "ANHDEPZAI ERROR\n\n" ..
        "Không tìm thấy thư viện!\n" ..
        "Hãy kiểm tra thư mục src."
    )
    return
end

-- Tải module
local function loadModule(name)
    local path = ROOT .. "/src/" .. name .. ".lua"
    local file, err = loadfile(path)

    if not file then
        error("Module error: " .. tostring(err))
    end

    return file()
end

local ok, Core, Theme, Widgets, Menu = pcall(function()
    return
        loadModule("core"),
        loadModule("theme"),
        loadModule("widgets"),
        loadModule("menu")
end)

if not ok then
    gg.alert("Lỗi tải thư viện:\n" .. tostring(Core))
    return
end

gg.toast("ANHDEPZAI V2.0 LOADED")

-- Vòng lặp menu
while true do
    if gg.isVisible(true) then
        gg.setVisible(false)

        local success, err = pcall(function()
            Menu.run(Core, Theme, Widgets)
        end)

        if not success then
            gg.alert("Menu Error:\n" .. tostring(err))
        end
    end

    gg.sleep(100)
end
