----------------------------------------------------------------------------------------
-- HYPRLAND CONFIGURATION — vvaxis (swordfish)
-- Hyprland 0.57+: a config agora e Lua. O formato antigo (.conf) foi removido.
-- Wiki: https://wiki.hypr.land/Configuring/
----------------------------------------------------------------------------------------

-- Cores do tema (gerado pelo recolor.sh — nao editar a mao)
local c = require("colors")

--------------------------
--- 1. MONITORS ---
--------------------------
-- Casado pela descricao, nao pelo conector (DP-2/DP-3), pra sobreviver a troca de placa
hl.monitor({
    output   = "desc:AOC 2460G4 0x00000036",
    mode     = "1920x1080@144",
    position = "0x0",
    scale    = "1",
})

--------------------------
--- 2. MY PROGRAMS ---
--------------------------
-- Os atalhos de programas (terminal, menu, navegador...) ficam no keybinds.lua,
-- que e onde sao usados.

--------------------------
--- 3. AUTOSTART ---
--------------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("kitty")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("waybar & dunst & hypridle")
    hl.exec_cmd("nm-applet")
end)

--------------------------
--- 4. ENVIRONMENT VARIABLES ---
--------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_RELAX_RGBA", "1")

-- Cache de shader do Mesa. O padrao e 1 GB; o Witcher 3 Remastered gera
-- shader suficiente pra encher e comecar a descartar, o que vira recompilacao
-- (engasgo ao entrar numa area) na sessao seguinte.
hl.env("MESA_SHADER_CACHE_MAX_SIZE", "4G")

--------------------------
--- 5. LOOK AND FEEL ---
--------------------------
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

local function anim(leaf, speed, bezier, style)
    hl.animation({ leaf = leaf, enabled = true, speed = speed, bezier = bezier, style = style })
end
anim("global",           10,   "default")
anim("border",           5.39, "easeOutQuint")
anim("windows",          4.79, "easeOutQuint")
anim("windowsIn",        4.1,  "easeOutQuint", "popin 87%")
anim("windowsOut",       1.49, "linear",       "popin 87%")
anim("fadeIn",           1.73, "almostLinear")
anim("fadeOut",          1.46, "almostLinear")
anim("fade",             3.03, "quick")
anim("layers",           3.81, "easeOutQuint")
anim("layersIn",         4,    "easeOutQuint", "fade")
anim("layersOut",        1.5,  "linear",       "fade")
anim("fadeLayersIn",     1.79, "almostLinear")
anim("fadeLayersOut",    1.39, "almostLinear")
anim("workspaces",       1.94, "almostLinear", "fade")
anim("workspacesIn",     1.21, "almostLinear", "fade")
anim("workspacesOut",    1.94, "almostLinear", "fade")
anim("zoomFactor",       7,    "quick")
anim("specialWorkspace", 3,    "easeOutQuint", "slidevert")

hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 2,
        col = {
            active_border   = c.color1,
            inactive_border = c.color0,
        },
        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 0,
        -- rounding_power omitido: minimo e 1, e sem rounding nao tem efeito

        -- Saturacao (1.0 = neutro). Editar o valor dentro do .frag.
        screen_shader = "/home/vvaxis/.config/hypr/shaders/saturation.frag",

        active_opacity   = 1,
        inactive_opacity = 0.6,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled           = true,
            size              = 2,
            passes            = 2,
            new_optimizations = true,
            vibrancy          = 0.1696,
        },
    },

    animations = { enabled = true },

    dwindle = { preserve_split = true },
    master  = { new_status = "master" },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        background_color         = "rgb(010204)",

        -- VRR desligado: os modos 1 e 2 causavam cintilacao sutil no desktop.
        vrr = 0,
    },

    --------------------------
    --- 6. INPUT ---
    --------------------------
    input = {
        kb_layout  = "br",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        repeat_rate  = 40,
        repeat_delay = 200,

        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 a 1.0, 0 = neutro

        touchpad = { natural_scroll = false },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Example per-device config
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

-- O touchpad do DualSense aparece como mouse e mexe o cursor quando
-- encostado. Desativado como apontador — os botoes do controle seguem
-- funcionando normalmente nos jogos.
hl.device({
    name    = "sony-interactive-entertainment-dualsense-wireless-controller-touchpad",
    enabled = false,
})

--------------------------
--- 7. KEYBINDINGS e 8. WINDOWS ---
--------------------------
require("keybinds")
require("windowrules")
