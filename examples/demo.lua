-- ANHDEPZAI DEMO

local ROOT = "/sdcard/ANHDEPZAI"

local Core = dofile(ROOT .. "/src/core.lua")
local Widgets = dofile(ROOT .. "/src/widgets.lua")

Core.toast("Demo started")

local value = Widgets.slider(
    "Demo Slider",
    0,
    100,
    50
)

gg.alert("Giá trị đã chọn: " .. value)
