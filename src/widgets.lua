-- ANHDEPZAI WIDGETS

local Widgets = {}

function Widgets.button(name, callback)
    if callback then
        callback()
    end
end

function Widgets.toggle(name, default)
    local state = default or false

    state = not state

    gg.toast(
        name .. ": " ..
        (state and "ON" or "OFF")
    )

    return state
end

function Widgets.slider(name, min, max, default)
    local result = gg.prompt(
        {name},
        {default},
        {"number"}
    )

    if not result then
        return default
    end

    local value = tonumber(result[1])

    if not value then
        return default
    end

    return math.max(min, math.min(max, value))
end

return Widgets
