hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

hl.config({
    input = {
        natural_scroll = true,
        touchpad = { natural_scroll = true },
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
end)

hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))
hl.bind("SUPER + W", hl.dsp.window.close())
hl.bind("SUPER + Space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind("SUPER + CTRL + Q", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind("SUPER + SHIFT + Q", hl.dsp.exit())

hl.bind("SUPER + SHIFT + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.focus({ direction = "right" }))

hl.bind("SUPER + SHIFT + Return", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("SUPER + ALT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("ALT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold reverse"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("noctalia msg media toggle"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("noctalia msg media previous"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("noctalia msg media next"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), { repeating = true })

for workspace = 1, 10 do
    local key = workspace % 10 -- Workspace 10 is on key 0.
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end
