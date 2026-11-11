-- =========================
-- WINDOW RULES — Hyprland 0.57 (Lua)
-- =========================

-- Smart gaps examples (disabled by default)
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- Ignore maximize requests from apps
hl.window_rule({
    name = "windowrule-1",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix XWayland drag issues
hl.window_rule({
    name = "windowrule-2",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "windowrule-3",
    match = { class = "zoom", title = "menu window" },
    stay_focused = true,
})

hl.window_rule({
    name = "windowrule-4",
    match = { class = "zoom", title = "confirm window" },
    stay_focused = true,
})

-- === VM virt-manager window ===
hl.window_rule({
    name = "windowrule-vm",
    match = { class = "^(virt-manager)$" },
    float = true,
    size = "1280 800",
})

-- === Calendario (khal) ===
-- Flutuante, 45% x 40% da tela, no canto superior direito, sempre no workspace atual
hl.window_rule({
    name = "windowrule-5",
    match = { class = "^(calendar)$" },
    float = true,
    size = "(monitor_w*0.45) (monitor_h*0.4)",
    move = "((monitor_w*1.09)-(monitor_w*0.55)) ((monitor_w*1.0)-(monitor_w*0.965))",
    workspace = "current",
})

-- === Spotify scratchpad ===
hl.window_rule({
    name = "spotify-scratchpad",
    match = { class = "^([Ss]potify)$" },
    workspace = "special:spotify silent",
    float = true,
    size = "1440 810",
    center = true,
    opacity = 0.88,
})

-- === btop scratchpad ===
hl.window_rule({
    name = "btop-scratchpad",
    match = { class = "^(btop-scratchpad)$" },
    workspace = "special:btop silent",
    float = true,
    size = "1248 756",
    center = true,
    opacity = 1.0,
})

-- === Terminal scratchpad ===
hl.window_rule({
    name = "term-scratchpad",
    match = { class = "^(term-scratchpad)$" },
    workspace = "special:term silent",
    float = true,
    size = "1400 540",
    move = "260 540",
    opacity = 0.88,
})

-- === WhatsApp scratchpad ===
hl.window_rule({
    name = "whatsapp-scratchpad",
    match = { class = "^(wasistlos)$" },
    workspace = "special:whatsapp silent",
    float = true,
    size = "1440 810",
    center = true,
    opacity = 1.0,
})

-- === Audio scratchpad (wiremix) ===
hl.window_rule({
    name = "audio-scratchpad",
    match = { class = "^(audio-scratchpad)$" },
    workspace = "special:audio silent",
    float = true,
    size = "1000 620",
    center = true,
    opacity = 1.0,
})

-- === Bluetooth scratchpad ===
hl.window_rule({
    name = "bt-scratchpad",
    match = { class = "^(bt-scratchpad)$" },
    workspace = "special:bluetooth silent",
    float = true,
    size = "900 600",
    center = true,
    opacity = 1.0,
})

hl.layer_rule({
    name = "layerrule-1",
    match = { namespace = "class:^(calendar)$" },
    blur = true,
})

-- The Witcher 2 — roda em janela (Fullscreen=0 no User.ini). O mode-set do
-- fullscreen exclusivo trava o XWayland numa tela preta; o compositor faz o
-- fullscreen no lugar, sem trocar o modo de video.
hl.window_rule({
    name = "windowrule-witcher2",
    match = { class = "(?i)^(witcher2\\.exe)$" },
    fullscreen = true,
})
