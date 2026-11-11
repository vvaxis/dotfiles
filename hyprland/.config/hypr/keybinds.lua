--------------------------
---     KEYBINDINGS     ---
--------------------------

-- Programas. Ficam aqui, e nao no hyprland.lua, porque so os atalhos usam,
-- e em Lua uma variavel `local` nao atravessa de um arquivo pro outro.
local HOME         = os.getenv("HOME")
local terminal     = "kitty"
local fileManager  = "kitty -e yazi"
local menu         = "rofi -show drun"
local browser      = "librewolf"
local HYPRSHOT_DIR = HOME .. "/Pictures/screenshots"
local USER_LOG     = HOME .. "/swordfish.txt"
local HYPR_DIR     = HOME .. "/dotfiles/hyprland/.config/hypr"

local mainMod = "SUPER"
local exec    = hl.dsp.exec_cmd

-- System controls
hl.bind(mainMod .. " + Z",         exec(terminal))
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + M",         hl.dsp.exit())
hl.bind(mainMod .. " + E",         exec(fileManager))
hl.bind(mainMod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "maximized",  action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + TAB",       exec(menu))
hl.bind(mainMod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mainMod .. " + T",         hl.dsp.layout("togglesplit"))

hl.bind(mainMod .. " + B", exec("toggle-scratchpad bluetooth bt-scratchpad kitty --class bt-scratchpad -o background_opacity=1 -e bluetuith"))
hl.bind(mainMod .. " + A", exec(browser))

-- Mod+H abre os dois arquivos de propósito (config principal e atalhos)
hl.bind(mainMod .. " + H", exec(terminal .. " -e micro " .. HYPR_DIR .. "/hyprland.lua"))
hl.bind(mainMod .. " + H", exec(terminal .. " -e micro " .. HYPR_DIR .. "/keybinds.lua"))
hl.bind(mainMod .. " + U", exec(terminal .. " -e micro " .. USER_LOG))
hl.bind(mainMod .. " + G", exec("toggle-scratchpad btop btop-scratchpad kitty --class btop-scratchpad -e btop"))
hl.bind(mainMod .. " + escape",    exec("hyprlock"))
hl.bind(mainMod .. " + SHIFT + W", exec("pkill waybar && waybar &"))
hl.bind(mainMod .. " + F1",        exec("dunstctl set-paused toggle"))
hl.bind(mainMod .. " + N",         exec("dunstctl history-pop")) -- abre e fecha painel

-- Screenshots (o antigo usava $shiftMod, que nunca foi definido; o certo e SHIFT)
hl.bind("SHIFT + PRINT",           exec("hyprshot -m window -o " .. HYPRSHOT_DIR))
hl.bind("PRINT",                   exec("hyprshot -m output -o " .. HYPRSHOT_DIR))
hl.bind(mainMod .. " + PRINT",     exec("hyprshot -m region -o " .. HYPRSHOT_DIR))

-- Navigation
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right"}))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces (1-9, e 0 = 10) + mover janela ativa pra eles
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scratchpads (special workspaces)
hl.bind(mainMod .. " + S",          exec("toggle-scratchpad spotify Spotify spotify"))
hl.bind(mainMod .. " + SHIFT + S",  hl.dsp.window.move({ workspace = "special:spotify" }))
hl.bind(mainMod .. " + apostrophe", exec("toggle-scratchpad term term-scratchpad kitty --class term-scratchpad"))
hl.bind(mainMod .. " + W",          exec("toggle-scratchpad whatsapp wasistlos wasistlos"))
hl.bind(mainMod .. " + D",          exec("toggle-scratchpad audio audio-scratchpad kitty --class audio-scratchpad -o background_opacity=1 -e wiremix"))
hl.bind(mainMod .. " + SHIFT + D",  hl.dsp.window.move({ workspace = "special:audio" }))

-- Mouse: arrastar e redimensionar janelas
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Multimedia and brightness keys
local lr = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  exec("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), lr)
hl.bind("XF86AudioLowerVolume",  exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      lr)
hl.bind("XF86AudioMute",         exec("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     lr)
hl.bind("XF86AudioMicMute",      exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   lr)
hl.bind("XF86MonBrightnessUp",   exec("brightnessctl -e4 -n2 set 5%+"),                  lr)
hl.bind("XF86MonBrightnessDown", exec("brightnessctl -e4 -n2 set 5%-"),                  lr)

-- Player controls (requires playerctl)
local l = { locked = true }
hl.bind("XF86AudioNext",  exec("playerctl next"),       l)
hl.bind("XF86AudioPause", exec("playerctl play-pause"), l)
hl.bind("XF86AudioPlay",  exec("playerctl play-pause"), l)
hl.bind("XF86AudioPrev",  exec("playerctl previous"),   l)

-- Salvar clipe OBS
hl.bind("ALT + F10", exec('obs-cmd -w "obsws://localhost:4455/2LU8cbN1p6UHWDOr" replay save'))

-- VM (Excel)
hl.bind(mainMod .. " + SHIFT + E", exec("virsh --connect qemu:///system start windows10-excel 2>/dev/null; virt-manager --connect qemu:///system --show-domain-console windows10-excel"))

-- Modo resize: SUPER + R entra, WASD redimensiona (repetivel), Esc sai
hl.bind("SUPER + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    hl.bind("D", hl.dsp.window.resize({ x =  20, y =   0, relative = true }), { repeating = true })
    hl.bind("A", hl.dsp.window.resize({ x = -20, y =   0, relative = true }), { repeating = true })
    hl.bind("W", hl.dsp.window.resize({ x =   0, y = -20, relative = true }), { repeating = true })
    hl.bind("S", hl.dsp.window.resize({ x =   0, y =  20, relative = true }), { repeating = true })
    hl.bind("escape", hl.dsp.submap("reset"))
end)
