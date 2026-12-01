-- ANHDEPZAI MENU

local Menu = {}

function Menu.run(Core, Theme, Widgets)

    while true do

        local choice = gg.choice({

            "🔹 Chức năng 1",
            "🔹 Chức năng 2",
            "🔹 Chức năng 3",
            "⚙️ Cài đặt",
            "ℹ️ Thông tin",
            "🔙 Đóng MENU"

        }, nil,
        Theme.title .. " V" .. Core.version ..
        "\n━━━━━━━━━━━━━━━━")

        if choice == nil then
            return
        end

        if choice == 1 then

            Core.toast("Chức năng 1")

        elseif choice == 2 then

            Core.toast("Chức năng 2")

        elseif choice == 3 then

            Core.toast("Chức năng 3")

        elseif choice == 4 then

            local value = Widgets.slider(
                "Điều chỉnh giá trị",
                0,
                100,
                50
            )

            Core.toast("Giá trị: " .. value)

        elseif choice == 5 then

            Core.info()

        elseif choice == 6 then

            return

        end
    end
end

return Menu
