-- Keybinds Configuration --

-- Some commands have multiple binds, it was made for diferent types of use(rs) --

-- I tryed to make the Keybinds the confortable & "defaultiest" as possible. U can change it anyway --

-- Default Proegrams --

local ide =             "codium"
local logoff =          "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
local browser =         "firefox"
local terminal =        "kitty"
local launcher =        "pkill rofi || rofi -show drun"
local statusBar =       "pkill waybar || waybar"
local wallpaper =       "pkill hyprpaper || hyprpaper"
local fullprint =       "grim ~/Imagens/prints/print_$(date +%Y%m%d_%H%M%S).png"
local lockScreen =      "hyprlock"
local fileManager =     "nautilus"
local regionPrint =     "grim -g $(slurp) ~/Imagens/prints/print_$(date +%Y%m%d_%H%M%S).png"
local sessionMenu =     "nwg-bar"
local desktopShell =    "pkill quickshell || quickshell"

-- local daw =             "your path to your daw(or name)"
-- local mineLauncher =    "your path for your mine launcher(or name)"

-- Main Modifyer (super is "windows" key) --
local mainMod = "SUPER"

-- Terminal --
hl.bind(mainMod .. " + KP_Insert",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Insert",       hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Return",       hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q",            hl.dsp.exec_cmd(terminal))

-- Close --
hl.bind(mainMod .. " + C",            hl.dsp.window.close())
hl.bind(mainMod .. " + Delete",       hl.dsp.window.close())
hl.bind(mainMod .. " + KP_Delete",    hl.dsp.window.close())
hl.bind(mainMod .. " + Backspace",    hl.dsp.window.close())

-- Super + Midlle click closes window in -- Mouse binds -- --

hl.bind(mainMod .. " + Space",      hl.dsp.exec_cmd(launcher))

-- The FBI!!! :O --
hl.bind(mainMod .. " + F",    hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B",    hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + I",    hl.dsp.exec_cmd(ide))
hl.bind(mainMod .. " + P",    hl.dsp.exec_cmd(lockScreen))
--hl.bind(mainMod .. " + D",    hl.dsp.exec_cmd(daw))
--hl.bind(mainMod .. " + M",    hl.dsp.exec_cmd(mineLauncher))


-- Status Bar & Wallpaper --
hl.bind(mainMod .. " + End",              hl.dsp.exec_cmd(wallpaper))
hl.bind(mainMod .. " + ALT + End",        hl.dsp.exec_cmd(statusBar))
hl.bind(mainMod .. " + CONTROL + End",    hl.dsp.exec_cmd(desktopShell))

hl.bind(mainMod .. " + KP_End",              hl.dsp.exec_cmd(wallpaper))
hl.bind(mainMod .. " + ALT + KP_End",        hl.dsp.exec_cmd(statusBar))
hl.bind(mainMod .. " + CONTROL + KP_End",    hl.dsp.exec_cmd(desktopShell))

-- Log Off --
hl.bind("CONTROL + ALT + Delete",   hl.dsp.exec_cmd(logoff))
hl.bind("ALT + F4",                 hl.dsp.exec_cmd(sessionMenu))

-- Window Control --

-- Focus --
hl.bind(mainMod .. " + k",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j",    hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + h",    hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l",    hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + up",       hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",     hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + left",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",    hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + KP_up",       hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + KP_down",     hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + KP_left",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + KP_right",    hl.dsp.focus({ direction = "right" }))


-- Move --
hl.bind(mainMod .. " + CONTROL + k",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CONTROL + j",    hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CONTROL + h",    hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CONTROL + l",    hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + CONTROL + up",       hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CONTROL + down",     hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CONTROL + left",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CONTROL + right",    hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + CONTROL + KP_up",       hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CONTROL + KP_down",     hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CONTROL + KP_left",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CONTROL + KP_right",    hl.dsp.window.move({ direction = "right" }))

-- Resize --
hl.bind(mainMod .. " + ALT + k",    hl.dsp.window.resize({ x = 0, y = 25,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + j",    hl.dsp.window.resize({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + h",    hl.dsp.window.resize({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + l",    hl.dsp.window.resize({ x = 25,  y = 0, relative = true }), { repeating = true })

hl.bind(mainMod .. " + ALT + up",       hl.dsp.window.resize({ x = 0, y = 25,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + down",     hl.dsp.window.resize({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + left",     hl.dsp.window.resize({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + right",    hl.dsp.window.resize({ x = 25,  y = 0, relative = true }), { repeating = true })

hl.bind(mainMod .. " + ALT + KP_up",       hl.dsp.window.resize({ x = 0, y = 25,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + KP_down",     hl.dsp.window.resize({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + KP_left",     hl.dsp.window.resize({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + KP_right",    hl.dsp.window.resize({ x = 25,  y = 0, relative = true }), { repeating = true })

-- Move (floating) --
hl.bind(mainMod .. " + CONTROL + ALT + k",    hl.dsp.window.move({ x = 0, y = 25,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + j",    hl.dsp.window.move({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + h",    hl.dsp.window.move({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + l",    hl.dsp.window.move({ x = 25,  y = 0, relative = true }), { repeating = true })

hl.bind(mainMod .. " + CONTROL + ALT + up",       hl.dsp.window.move({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + down",     hl.dsp.window.move({ x = 0, y =  25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + left",     hl.dsp.window.move({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + right",    hl.dsp.window.move({ x = 25,  y = 0, relative = true }), { repeating = true })

hl.bind(mainMod .. " + CONTROL + ALT + KP_up",       hl.dsp.window.move({ x = 0, y = 25,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + KP_down",     hl.dsp.window.move({ x = 0, y = -25, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + KP_left",     hl.dsp.window.move({ x = -25, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CONTROL + ALT + KP_right",    hl.dsp.window.move({ x = 25,  y = 0, relative = true }), { repeating = true })


-- Move (Workspaces) --
hl.bind(mainMod .. " + Page_Up",     hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + Page_Down",   hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + CONTROL + Page_Up",   hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + CONTROL + Page_Down", hl.dsp.window.move({ workspace = "+1" }))

hl.bind(mainMod .. " + KP_Page_Up",     hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + KP_Page_Down",   hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + CONTROL + KP_Page_Up",   hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + CONTROL + KP_Page_Down", hl.dsp.window.move({ workspace = "+1" }))


-- State --
hl.bind(mainMod .. " + Period",       hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Semicolon",    hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + Slash",        hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + Comma",        hl.dsp.window.pseudo())

hl.bind(mainMod .. " + X",    hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + A",    hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + Z",    hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + S",    hl.dsp.window.pseudo())


hl.bind(mainMod .. " + KP_Subtract",    hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + KP_Divide",      hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + KP_Multiply",    hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + KP_Add",         hl.dsp.window.pseudo())


-- Workspace Control --
for i = 1, 10 do
    local ws = i % 10
    hl.bind(mainMod .. " + " .. ws,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + CONTROL + " .. ws,   hl.dsp.window.move({ workspace = i }))
end

-- Special Workspaces --
hl.bind(mainMod .. " + Home",                   hl.dsp.workspace.toggle_special("Home"))
hl.bind(mainMod .. " + ALT + Home",             hl.dsp.workspace.toggle_special("Alternative"))
hl.bind(mainMod .. " + CONTROL + Home",         hl.dsp.window.move({ workspace = "special:Home" }))
hl.bind(mainMod .. " + CONTROL + ALT + Home",   hl.dsp.window.move({ workspace = "special:Alternative" }))

hl.bind(mainMod .. " + KP_Home",                    hl.dsp.workspace.toggle_special("Home"))
hl.bind(mainMod .. " + ALT + KP_Home",              hl.dsp.workspace.toggle_special("Alternative"))
hl.bind(mainMod .. " + CONTROL + KP_Home",          hl.dsp.window.move({ workspace = "special:Home" }))
hl.bind(mainMod .. " + CONTROL + ALT + KP_Home",    hl.dsp.window.move({ workspace = "special:Alternative" }))


-- Mouse Binds --

hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "+1" }))

hl.bind(mainMod .. " + CONTROL +  mouse_up",    hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + CONTROL +  mouse_down",  hl.dsp.window.move({ workspace = "+1" }))

hl.bind(mainMod .. " + mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",  hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse:274",  hl.dsp.window.close())


-- Misc --
hl.bind("Print", hl.dsp.exec_cmd(fullprint))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(regionPrint))

hl.bind("XF86MonBrightnessDown",    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",      hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",     hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",            hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume",     hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

hl.bind(mainMod .. " + F1",     hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })
hl.bind(mainMod .. " + F2",     hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind(mainMod .. " + F8",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind(mainMod .. " + F9",     hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind(mainMod .. " + F11",    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind(mainMod .. " + F12",    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

hl.bind("XF86AudioNext",    hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause",   hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",    hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",    hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind(mainMod .. " + F2 ",    hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind(mainMod .. " + F3 ",    hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind(mainMod .. " + F10 ",   hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })


-- Layouts control --
hl.bind(mainMod .. " + SHIFT + D ", function ()
    local layouts   = { "scrolling", "dwindle" }
    local next_layout

    local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
    if not workspace then return end

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            next_layout = layouts[ i % #layouts + 1 ]
            goto dispatch
        end
    end

    ::dispatch::
    hl.workspace_rule({ workspace = workspace.addressable_name, layout = next_layout })
end)

