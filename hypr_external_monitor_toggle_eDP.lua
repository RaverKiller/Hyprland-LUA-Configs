-- 1. Setup your default monitor rules
-- (Keep eDP-1 enabled by default so it works at boot if no monitor is plugged in)
hl.monitor({ output = "DP-1", mode = "preferred", position = "0x0", scale = 1 })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })

-- 2. Define the automation function
local function update_monitors()
    -- We use hl.get_monitors() to check what's currently plugged in
    local monitors = hl.get_monitors()
    local has_external = false

    for _, mon in ipairs(monitors) do
        if mon.name ~= "eDP-1" then
            has_external = true
            break
        end
    end

    -- If an external screen is found, disable the laptop screen layout
    if has_external then
        hl.monitor({ output = "eDP-1", disabled = true })
    else
        -- If no external screen is found, safely re-enable the laptop screen
        hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })
    end
end

-- 3. Hook the function into Hyprland's hardware events
hl.on("monitor.added", update_monitors)
hl.on("monitor.removed", update_monitors)
hl.on("hyprland.start", update_monitors) -- Run once at boot just in case you're already docked
